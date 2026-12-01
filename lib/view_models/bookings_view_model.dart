import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/booking.dart';
import '../models/pricing.dart';
import '../data/repositories/ember_repository.dart';
import '../models/availability.dart';

/// My bookings tab, booking details, reschedule, late notice and cancelling.
class BookingsViewModel extends ChangeNotifier {
  BookingsViewModel(this._repo);
  final EmberRepository _repo;

  /// Free and taken hours on [date], for picking a new time.
  Future<DayAvailability> dayAvailability(DateTime date) => _repo.dayAvailability(date);

  List<Booking> all = const [];
  bool loading = false;
  bool loadedOnce = false;
  String? error;
  String query = '';
  bool showPast = false;

  /// Last known next game, kept on the phone for the offline screen.
  ({String court, String when, String code})? savedPass;

  List<Booking> get upcoming => all.where((b) => b.isUpcoming).toList();

  Booking? get nextGame {
    final list = upcoming..sort((a, b) => a.startsAt.compareTo(b.startsAt));
    return list.isEmpty ? null : list.first;
  }

  List<Booking> get visible {
    final list = all.where((b) => showPast ? !b.isUpcoming : b.isUpcoming).where((b) => b.matches(query)).toList();
    list.sort((a, b) => showPast ? b.startsAt.compareTo(a.startsAt) : a.startsAt.compareTo(b.startsAt));
    return list;
  }

  Booking? byId(String id) {
    for (final b in all) {
      if (b.id == id) return b;
    }
    return null;
  }

  Future<void> load() async {
    loading = true;
    error = null;
    notifyListeners();
    try {
      all = await _repo.myBookings();
      loadedOnce = true;
      await _savePass();
    } catch (e) {
      error = '$e';
      await _loadPass();
    } finally {
      loading = false;
      notifyListeners();
    }
  }

  Future<void> _savePass() async {
    final n = nextGame;
    final prefs = await SharedPreferences.getInstance();
    if (n == null) {
      await prefs.remove('saved_pass');
      savedPass = null;
      return;
    }
    savedPass = (court: n.courtName, when: '${_short(n.date)} · ${n.timeText}', code: n.code);
    await prefs.setString('saved_pass', jsonEncode({'court': n.courtName, 'when': savedPass!.when, 'code': n.code}));
  }

  Future<void> _loadPass() async {
    final prefs = await SharedPreferences.getInstance();
    final s = prefs.getString('saved_pass');
    if (s == null) return;
    final m = jsonDecode(s) as Map<String, dynamic>;
    savedPass = (court: m['court'] as String, when: m['when'] as String, code: m['code'] as String);
  }

  String _short(DateTime d) {
    const wd = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    const mo = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
    return '${wd[d.weekday - 1]}, ${mo[d.month - 1]} ${d.day}';
  }

  void setQuery(String q) {
    query = q;
    notifyListeners();
  }

  void setShowPast(bool v) {
    showPast = v;
    notifyListeners();
  }

  /// Returns null on success, or an error message.
  Future<String?> cancel(Booking b, String reason) => _act(() => _repo.cancelBooking(b, reason));

  Future<String?> setLateNotice(Booking b, bool late) => _act(() => _repo.setLateNotice(b.id, late));

  /// Returns the refund amount (0 if none) or throws a message.
  Future<(int?, String?)> reschedule(Booking b, Pricing p, {required String courtId, required DateTime date, required int startHour}) async {
    try {
      final refund = await _repo.reschedule(b, p, courtId: courtId, date: date, startHour: startHour);
      await load();
      return (refund, null);
    } catch (e) {
      return (null, '$e');
    }
  }

  Future<String?> _act(Future<void> Function() run) async {
    try {
      await run();
      await load();
      return null;
    } catch (e) {
      return '$e';
    }
  }

  void clear() {
    all = const [];
    loadedOnce = false;
    notifyListeners();
  }
}
