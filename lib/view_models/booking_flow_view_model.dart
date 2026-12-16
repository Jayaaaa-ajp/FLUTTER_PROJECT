import 'dart:async';

import 'package:flutter/foundation.dart';

import '../core/formatters.dart';
import '../models/availability.dart';
import '../models/booking_draft.dart';
import '../models/court.dart';
import '../models/hour_pick.dart';
import '../models/player.dart';
import '../models/pricing.dart';
import '../data/repositories/ember_repository.dart';

/// Drives the 3-step booking: pick time → review (slot held) → pay 50% or
/// full and upload the receipt. One instance per booking attempt.
class BookingFlowViewModel extends ChangeNotifier {
  BookingFlowViewModel({
    required EmberRepository repo,
    required this.pricing,
    required this.courts,
    required this.court,
    DateTime? date,
  })  : _repo = repo, // ignore: prefer_initializing_formals
        date = dateOnly(date ?? DateTime.now()) {
    loadDay();
  }

  final EmberRepository _repo;
  final Pricing pricing;
  final List<Court> courts;

  PaymentAccounts get accounts => _repo.accounts;

  // ---- Step 1: pick date and time ----
  Court court;
  DateTime date;
  int hours = 1;
  int? startHour;
  DayAvailability? day;
  bool loadingDay = false;

  // ---- Step 2: review ----
  BookingDraft? draft;
  Duration holdLeft = Duration.zero;
  Timer? _timer;

  // ---- Step 3: pay ----
  bool payFull = false;
  PayMethod method = PayMethod.gcash;
  String? receiptBase64;
  String? receiptName;
  bool paid = false;

  bool busy = false;
  String? error;

  /// Start times that fit the current length (used for suggestions).
  List<Slot> get slots => day == null ? const [] : day!.slotsFor(courtId: court.id, hours: hours, pricing: pricing);

  /// One tile per hour of the day, each showing if that single hour is free.
  List<Slot> get hourSlots => day == null ? const [] : day!.slotsFor(courtId: court.id, hours: 1, pricing: pricing);

  /// Longest booking allowed in one go (house rule: 3 hours).
  int get maxHours => pricing.maxHours.clamp(1, 3);

  bool _hourFree(int h) => hourSlots.any((s) => s.hour == h && s.isOpen);

  int get selectedPrice => startHour == null ? 0 : pricing.courtTotal(startHour!, hours);

  bool get holdExpired => draft?.holdExpiresAt != null && holdLeft <= Duration.zero;

  int get total => draft?.total(pricing) ?? 0;
  int get payNow => payFull ? total : pricing.downPayment(total);
  int get balance => total - payNow;

  /// Start times near [hour] that fit the chosen length (for the "next hour
  /// is already booked" sheet), plus the longest shorter booking at [hour].
  ({int? shorter, List<int> nearby}) suggestionsFor(int hour) {
    int? shorter;
    for (var d = hours - 1; d >= 1; d--) {
      final s = day!.slotsFor(courtId: court.id, hours: d, pricing: pricing);
      if (s.any((x) => x.hour == hour && x.isOpen)) {
        shorter = d;
        break;
      }
    }
    final open = slots.where((s) => s.isOpen).map((s) => s.hour).toList()
      ..sort((a, b) => (a - hour).abs().compareTo((b - hour).abs()));
    return (shorter: shorter, nearby: (open.take(3).toList()..sort()));
  }

  Future<void> loadDay() async {
    loadingDay = true;
    notifyListeners();
    try {
      day = await _repo.dayAvailability(date);
      if (startHour != null && !slots.any((s) => s.hour == startHour && s.isOpen)) startHour = null;
    } catch (e) {
      error = '$e';
    } finally {
      loadingDay = false;
      notifyListeners();
    }
  }

  /// Set when the picked start time stopped fitting (after changing the
  /// length or court), so the screen can say why and suggest other times.
  ({int hour, int hours, String reason})? lostPick;

  void selectCourt(Court c) {
    if (c.id == court.id) return;
    court = c;
    _keepPickIfItFits();
    notifyListeners();
  }

  void selectDate(DateTime d) {
    date = dateOnly(d);
    startHour = null;
    loadDay();
  }

  void selectHours(int h) {
    hours = h;
    _keepPickIfItFits();
    notifyListeners();
  }

  /// Keeps the picked start time if all its hours are still free; otherwise
  /// clears it and remembers why ([lostPick]).
  void _keepPickIfItFits() {
    final h = startHour;
    lostPick = null;
    if (h == null || day == null) return;
    final slot = slots.where((s) => s.hour == h).firstOrNull;
    if (slot != null && slot.isOpen) return;
    startHour = null;
    lostPick = (hour: h, hours: hours, reason: whyNotFit(h));
  }

  /// Plain reason a start time can't take [hours]: "8 PM is already booked".
  String whyNotFit(int start) {
    final one = day!.slotsFor(courtId: court.id, hours: 1, pricing: pricing);
    if (start + hours > pricing.closeHour) return 'the court closes at ${hourLabel(pricing.closeHour)}';
    for (var h = start; h < start + hours; h++) {
      final s = one.where((x) => x.hour == h).firstOrNull;
      if (s == null || !s.isOpen) return '${hourLabel(h)} is ${s?.state == SlotState.closed ? 'closed' : 'already booked'}';
    }
    return 'part of that time is taken';
  }

  void dismissLostPick() {
    lostPick = null;
    notifyListeners();
  }

  /// Tap an hour on the grid. The first tap picks a 1-hour booking; tapping
  /// the hours right after (or before) adds them, up to [maxHours]. Tapping
  /// the last picked hour removes it. Returns a message when the tap can't
  /// be applied (e.g. over the limit), else null.
  String? tapHour(int h) {
    lostPick = null;
    final r = HourPick(startHour, hours).tap(h, isFree: _hourFree, maxHours: maxHours);
    startHour = r.pick.start;
    hours = r.pick.hours;
    notifyListeners();
    return r.error;
  }

  void selectStart(int h, {int? withHours}) {
    if (withHours != null) hours = withHours;
    lostPick = null;
    startHour = h;
    notifyListeners();
  }

  /// Step 1 → 2. Locks every hour on the server for 10 minutes.
  Future<bool> holdSlot() async {
    if (startHour == null) return false;
    // Came back from step 2 and chose the same time: reuse the hold.
    final cur = draft;
    if (cur != null && !holdExpired && cur.court.id == court.id && cur.date == date &&
        cur.startHour == startHour && cur.hours == hours) {
      return true;
    }
    // Picked a different time: free the old hold first.
    if (cur != null && !paid) await releaseHold(reload: false);
    busy = true;
    error = null;
    notifyListeners();
    // Coming back from step 2 frees the old hold in the background; wait for
    // it so the new hold doesn't collide with our own old one.
    final pending = _releasing;
    if (pending != null) await pending;
    if (startHour == null) {
      busy = false;
      notifyListeners();
      return false;
    }
    final d = BookingDraft(court: court, date: date, startHour: startHour!, hours: hours, paddles: 0);
    try {
      await _repo.holdBooking(d, pricing);
      draft = d;
      _startTimer();
      return true;
    } catch (e) {
      error = '$e';
      await loadDay();
      return false;
    } finally {
      busy = false;
      notifyListeners();
    }
  }

  void _startTimer() {
    _timer?.cancel();
    void tick() {
      final end = draft?.holdExpiresAt;
      holdLeft = end == null ? Duration.zero : end.difference(DateTime.now());
      if (holdLeft <= Duration.zero) {
        _timer?.cancel();
        holdLeft = Duration.zero;
      }
      notifyListeners();
    }

    tick();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) => tick());
  }

  void setPlayers(int v) {
    draft!.players = v.clamp(1, BookingDraft.maxPlayers);
    notifyListeners();
  }

  void setPaddles(int v) {
    draft!.paddles = v.clamp(0, BookingDraft.maxPaddles);
    notifyListeners();
  }

  void setNote(String v) => draft!.note = v;

  /// Step 2 → 3. Saves players/paddles/note on the held booking.
  Future<bool> saveReview() async {
    if (holdExpired) {
      error = 'Your 10-minute hold ran out. Pick your time again.';
      notifyListeners();
      return false;
    }
    return _busy(() => _repo.updateHold(draft!, pricing));
  }

  void setPayFull(bool v) {
    payFull = v;
    notifyListeners();
  }

  void selectMethod(PayMethod m) {
    method = m;
    notifyListeners();
  }

  void setReceipt(String? base64, String? name) {
    receiptBase64 = base64;
    receiptName = name;
    notifyListeners();
  }

  /// Step 3. Sends the receipt; the court locks right away.
  Future<bool> submit() => _busy(() async {
        if (receiptBase64 == null) throw StateError('Upload your receipt to continue.');
        await _repo.submitPayment(draft!, pricing, method: method.name, full: payFull, receiptBase64: receiptBase64!);
        paid = true;
        _timer?.cancel();
      });

  /// Player backed out or the timer ran out: free the hours for others.
  Future<void> releaseHold({bool reload = true}) {
    final id = draft?.bookingId;
    _timer?.cancel();
    if (id == null || paid) return _releasing ?? Future.value();
    draft = null;
    holdLeft = Duration.zero;
    final run = () async {
      try {
        await _repo.releaseHold(id);
      } catch (_) {
        // The next hold also clears this player's old holds on the server.
      }
      if (reload) await loadDay();
    }();
    _releasing = run;
    return run.whenComplete(() {
      if (identical(_releasing, run)) _releasing = null;
    });
  }

  Future<void>? _releasing;

  Future<bool> _busy(Future<void> Function() run) async {
    busy = true;
    error = null;
    notifyListeners();
    try {
      await run();
      return true;
    } on StateError catch (e) {
      error = e.message;
      return false;
    } catch (e) {
      error = '$e';
      return false;
    } finally {
      busy = false;
      notifyListeners();
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}
