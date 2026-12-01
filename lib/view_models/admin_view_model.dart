import 'package:flutter/foundation.dart';

import '../core/formatters.dart';
import '../models/admin.dart';
import '../models/player.dart';
import '../models/court.dart';
import '../models/pricing.dart';
import '../data/repositories/admin_repository.dart';
import '../data/repositories/ember_repository.dart';

enum AdminTab { dashboard, schedule, bookings, more }

enum BookingFilter { today, upcoming, receipts, cancelled }

/// State for the owner's admin app.
class AdminViewModel extends ChangeNotifier {
  AdminViewModel(this._admin, this._repo);
  final AdminRepository _admin;
  final EmberRepository _repo;

  /// Where players pay (GCash, Maya, bank), as last loaded.
  PaymentAccounts get paymentAccounts => _repo.accounts;

  AdminTab tab = AdminTab.dashboard;

  Pricing pricing = Pricing.fallback;
  List<Court> courts = const [];

  /// Today: dashboard, walk-ins, queue.
  AdminDaySchedule? today;

  /// Selected day on the Schedule tab.
  DateTime scheduleDate = dateOnly(DateTime.now());
  AdminDaySchedule? schedule;

  List<AdminBookingRow> active = const [];
  List<AdminBookingRow> cancelled = const [];
  BookingFilter filter = BookingFilter.today;
  String query = '';

  List<RefundRequest> refunds = const [];
  List<PlayerReport> reports = const [];
  List<ClosedHour> closedHours = const [];
  List<OpenPlaySession> openPlays = const [];
  List<LiveAnnouncement> announcements = const [];
  int playerCount = 0;

  bool loading = false;
  String? error;

  List<String> get courtIds => courts.map((c) => c.id).toList();
  String courtName(String id) => courts.firstWhere((c) => c.id == id, orElse: () => courts.first).name;

  List<RefundRequest> get waitingRefunds => refunds.where((r) => r.status == 'waiting').toList();
  int get waitingRefundTotal => waitingRefunds.fold(0, (s, r) => s + r.amount);
  List<PlayerReport> get openReports => reports.where((r) => r.status != 'fixed').toList();
  int get receiptsToCheck => active.where((b) => b.receiptToCheck).length;
  bool get needsAttention => waitingRefunds.isNotEmpty || openReports.isNotEmpty;

  /// Open court-hours per day across both courts (32 for 2 × 16).
  int get capacityPerDay => pricing.openHours.length * courts.length;

  Map<String, QueuePlan?> get todayQueuePlans =>
      today == null ? const {} : today!.queuePlans(courtIds, pricing);

  List<AdminBookingRow> get visibleBookings {
    final t = dateOnly(DateTime.now());
    final list = switch (filter) {
      BookingFilter.today => active.where((b) => b.date == t),
      BookingFilter.upcoming => active.where((b) => b.date.isAfter(t)),
      BookingFilter.receipts => active.where((b) => b.receiptToCheck),
      BookingFilter.cancelled => cancelled,
    };
    return list.where((b) => b.matches(query)).toList();
  }

  void go(AdminTab t) {
    tab = t;
    notifyListeners();
  }

  Future<void> loadAll() => _load(() async {
        final results = await Future.wait([
          _repo.getPricing(),
          _repo.listCourts(),
          _admin.day(DateTime.now()),
          _admin.bookings(),
          _admin.refunds(),
          _admin.reports(),
          _admin.playerCount(),
          _admin.announcements(),
        ]);
        pricing = results[0] as Pricing;
        courts = results[1] as List<Court>;
        today = results[2] as AdminDaySchedule;
        final b = results[3] as ({List<AdminBookingRow> active, List<AdminBookingRow> cancelled});
        active = b.active;
        cancelled = b.cancelled;
        refunds = results[4] as List<RefundRequest>;
        reports = results[5] as List<PlayerReport>;
        playerCount = results[6] as int;
        announcements = results[7] as List<LiveAnnouncement>;
        schedule = scheduleDate == today!.date ? today : await _admin.day(scheduleDate);
      });

  Future<void> loadClosedHours() => _load(() async => closedHours = await _admin.closedHours());
  Future<void> loadOpenPlays() => _load(() async {
        openPlays = await _admin.openPlays();
        pricing = await _repo.getPricing();
      });

  Future<void> selectScheduleDate(DateTime d) async {
    scheduleDate = dateOnly(d);
    schedule = null;
    notifyListeners();
    await refreshSchedule();
  }

  Future<void> refreshSchedule() => _load(() async {
        schedule = await _admin.day(scheduleDate);
        if (scheduleDate == dateOnly(DateTime.now())) today = schedule;
      });

  Future<AdminDaySchedule> dayFor(DateTime d) => _admin.day(d);
  Future<SummaryData> summary(DateTime from, DateTime to) => _admin.summary(from, to);

  void setFilter(BookingFilter f) {
    filter = f;
    notifyListeners();
  }

  void setQuery(String q) {
    query = q;
    notifyListeners();
  }

  // ---------- actions (null on success, or an error message) ----------

  Future<AdminBookingDetail?> booking(String id) => _admin.booking(id);

  Future<String?> checkIn(String id) => _act(() => _admin.checkIn(id));
  Future<String?> undoCheckIn(String id) => _act(() => _admin.undoCheckIn(id));
  Future<String?> setPayState(AdminBookingDetail b, PayState s) => _act(() => _admin.setPayState(b, s));
  Future<String?> markBalancePaid(String id, int total) => _act(() => _admin.markBalancePaid(id, total));
  Future<String?> approvePayment(AdminBookingDetail b) => _act(() => _admin.approvePayment(b));
  Future<String?> rejectPayment(AdminBookingDetail b, String reason) => _act(() => _admin.rejectPayment(b, reason));
  Future<String?> receiptImage(String bookingId) => _admin.receiptImage(bookingId);
  Future<String?> reportPhoto(String id) => _admin.reportPhoto(id);
  Future<String?> savePaymentAccounts(PaymentAccounts a) => _act(() async {
        await _admin.savePaymentAccounts(a);
        await _repo.getPricing();
      });
  Future<String?> noShow(AdminBookingDetail b) => _act(() => _admin.noShow(b));
  Future<String?> cancelAndRefund(AdminBookingDetail b, String reason) =>
      _act(() => _admin.cancelAndRefund(b, reason));
  Future<String?> decideRefund(RefundRequest r, bool approve) =>
      _act(() => _admin.decideRefund(r, approve: approve));
  Future<String?> setReportStatus(PlayerReport r, String status) => _act(() => _admin.setReportStatus(r, status));

  Future<String?> walkIn({
    required String courtId,
    required int startHour,
    required int hours,
    required String name,
    String? phone,
    required String payMethod,
  }) =>
      _act(() => _admin.walkIn(
            courtId: courtId,
            date: DateTime.now(),
            startHour: startHour,
            hours: hours,
            name: name,
            phone: phone,
            payMethod: payMethod,
            total: pricing.courtTotal(startHour, hours),
          ));

  /// Books the queued player into their planned slot and takes them off the queue.
  Future<String?> serveQueued(QueuedPlayer q, QueuePlan plan, String payMethod) => _act(() async {
        await _admin.walkIn(
          courtId: plan.courtId,
          date: DateTime.now(),
          startHour: plan.startHour,
          hours: plan.hours,
          name: q.name,
          phone: q.phone,
          payMethod: payMethod,
          total: pricing.courtTotal(plan.startHour, plan.hours),
        );
        await _admin.queueSetStatus(q.id, 'served');
      });

  Future<String?> cancelWalkIn(String id) => _act(() => _admin.cancelWalkIn(id));
  Future<String?> queueAdd(String name, String? phone, int hours) => _act(() => _admin.queueAdd(name, phone, hours));
  Future<String?> queueRemove(String id) => _act(() => _admin.queueSetStatus(id, 'removed'));

  Future<String?> blockHours(List<String> courtIds, DateTime date, List<int> hours, String reason) => _act(() async {
        for (final c in courtIds) {
          await _admin.blockHours(c, date, hours, reason);
        }
        closedHours = await _admin.closedHours();
      });

  Future<String?> unblock(List<String> ids) => _act(() async {
        await _admin.unblock(ids);
        closedHours = await _admin.closedHours();
      });

  Future<String?> savePrices(List<int> rates) => _act(() => _admin.savePrices(rates));

  Future<String?> setOpenPlayPrice(int price) => _act(() async {
        await _admin.setOpenPlayPrice(price);
        openPlays = await _admin.openPlays();
      });

  Future<String?> createOpenPlay({
    required String courtId,
    required DateTime date,
    required int startHour,
    required int hours,
    required int maxPlayers,
    required String level,
  }) =>
      _act(() async {
        final ok = await _admin.createOpenPlay(
          courtId: courtId,
          date: date,
          startHour: startHour,
          hours: hours,
          maxPlayers: maxPlayers,
          level: level,
          price: pricing.openPlayPrice,
        );
        if (!ok) throw StateError('One of those hours was just booked. Pick another start time.');
        openPlays = await _admin.openPlays();
      });

  Future<String?> cancelOpenPlay(String id) => _act(() async {
        await _admin.cancelOpenPlay(id);
        openPlays = await _admin.openPlays();
      });

  Future<String?> announce(String title, String message, {required bool todayOnly}) =>
      _act(() => _admin.announce(title: title, message: message, todayOnly: todayOnly));

  Future<String?> removeAnnouncement(String id) => _act(() => _admin.removeAnnouncement(id));

  Future<String?> _act(Future<void> Function() run) async {
    try {
      await run();
      await loadAll();
      return null;
    } on StateError catch (e) {
      return e.message;
    } catch (e) {
      return '$e';
    }
  }

  Future<void> _load(Future<void> Function() run) async {
    loading = true;
    error = null;
    notifyListeners();
    try {
      await run();
    } catch (e) {
      error = '$e';
    } finally {
      loading = false;
      notifyListeners();
    }
  }
}
