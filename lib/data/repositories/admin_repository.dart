import 'dart:math';

import 'package:firebase_data_connect/firebase_data_connect.dart';

import '../../core/formatters.dart';
import '../../dataconnect_generated/ember.dart';
import '../../models/admin.dart';
import '../../models/player.dart';
import 'ember_repository.dart' show RepositoryFailure;

/// Owner-only reads and writes. The server rejects every call here unless
/// the signed-in account has the `role: owner` custom claim.
class AdminRepository {
  AdminRepository(this._db);
  final EmberConnector _db;
  final _random = Random();

  DateTime _local(Timestamp t) => t.toDateTime().toLocal();

  // ---------- reads ----------

  Future<AdminDaySchedule> day(DateTime date) => _guard(() async {
        final r = await _db.adminDay(date: dateOnly(date)).ref().execute(fetchPolicy: QueryFetchPolicy.serverOnly);
        return AdminDaySchedule(
          date: dateOnly(date),
          bookings: r.data.bookings
              .map((b) => AdminSlotBooking(
                    id: b.id,
                    code: b.code,
                    courtId: b.court.id,
                    startHour: b.startHour,
                    hours: b.hours,
                    players: b.players,
                    paddles: b.paddles,
                    total: b.total,
                    amountPaid: b.amountPaid,
                    payOption: b.payOption,
                    payMethod: b.payMethod,
                    status: b.status,
                    holdExpiresAt: _local(b.holdExpiresAt),
                    source: b.source,
                    userId: b.user?.id,
                    playerName: b.user?.name ?? b.guestName ?? 'Walk-in',
                    phone: b.user?.phone ?? b.guestPhone,
                    receiptUrl: b.receiptUrl,
                    receiptCheckedAt: b.receiptCheckedAt == null ? null : _local(b.receiptCheckedAt!),
                    lateNotice: b.lateNotice,
                  ))
              .toList(),
          blocked: r.data.blockedHours
              .map((x) => AdminBlocked(x.id, x.court.id, x.hour, x.reason, openPlayId: x.openPlay?.id))
              .toList(),
          queue: r.data.queueEntries
              .map((q) => QueuedPlayer(q.id, q.name, q.phone, q.hours, _local(q.arrivedAt)))
              .toList(),
        );
      });

  Future<({List<AdminBookingRow> active, List<AdminBookingRow> cancelled})> bookings() => _guard(() async {
        final r = await _db
            .adminBookings(from: dateOnly(DateTime.now()))
            .ref()
            .execute(fetchPolicy: QueryFetchPolicy.serverOnly);
        AdminBookingRow row(dynamic b) => AdminBookingRow(
              id: b.id,
              code: b.code,
              date: b.date,
              startHour: b.startHour,
              hours: b.hours,
              total: b.total,
              amountPaid: b.amountPaid,
              status: b.status,
              source: b.source,
              courtName: b.court.name,
              playerName: b.user?.name ?? b.guestName ?? 'Walk-in',
              receiptToCheck: b.receiptUrl != null && b.receiptCheckedAt == null,
            );
        return (active: r.data.active.map(row).toList(), cancelled: r.data.cancelled.map(row).toList());
      });

  Future<AdminBookingDetail?> booking(String id) => _guard(() async {
        final r = await _db.adminBooking(id: id).ref().execute(fetchPolicy: QueryFetchPolicy.serverOnly);
        final b = r.data.booking;
        if (b == null) return null;
        return AdminBookingDetail(
          id: b.id,
          code: b.code,
          date: b.date,
          startHour: b.startHour,
          hours: b.hours,
          players: b.players,
          paddles: b.paddles,
          note: b.note,
          courtTotal: b.courtTotal,
          paddleTotal: b.paddleTotal,
          total: b.total,
          amountPaid: b.amountPaid,
          payOption: b.payOption,
          status: b.status,
          payMethod: b.payMethod,
          receiptNo: b.receiptNo,
          receiptUrl: b.receiptUrl,
          receiptCheckedAt: b.receiptCheckedAt == null ? null : _local(b.receiptCheckedAt!),
          balancePaidAt: b.balancePaidAt == null ? null : _local(b.balancePaidAt!),
          lateNotice: b.lateNotice,
          paidAt: b.paidAt == null ? null : _local(b.paidAt!),
          cancelledAt: b.cancelledAt == null ? null : _local(b.cancelledAt!),
          cancelReason: b.cancelReason,
          checkedInAt: b.checkedInAt == null ? null : _local(b.checkedInAt!),
          source: b.source,
          courtName: b.court.name,
          userId: b.user?.id,
          playerName: b.user?.name ?? b.guestName ?? 'Walk-in',
          phone: b.user?.phone ?? b.guestPhone,
          email: b.user?.email,
        );
      });

  Future<List<RefundRequest>> refunds() => _guard(() async {
        final r = await _db.adminRefunds().ref().execute(fetchPolicy: QueryFetchPolicy.serverOnly);
        return r.data.refunds.map((x) {
          final b = x.booking;
          final op = x.openPlayJoin?.openPlay;
          return RefundRequest(
            id: x.id,
            amount: x.amount,
            reason: x.reason,
            status: x.status,
            createdAt: _local(x.createdAt),
            userId: x.user.id,
            playerName: x.user.name,
            bookingId: b?.id,
            code: b?.code ?? 'Open play',
            courtName: b?.court.name ?? op?.court.name ?? '',
            date: b?.date ?? op?.date ?? dateOnly(_local(x.createdAt)),
            startHour: b?.startHour ?? op?.startHour ?? 0,
            hours: b?.hours ?? 1,
            cancelledAt: b?.cancelledAt == null ? null : _local(b!.cancelledAt!),
            openPlay: b == null,
          );
        }).toList();
      });

  Future<List<PlayerReport>> reports() => _guard(() async {
        final r = await _db.adminReports().ref().execute(fetchPolicy: QueryFetchPolicy.serverOnly);
        return r.data.reports
            .map((x) => PlayerReport(
                  id: x.id,
                  category: x.category,
                  message: x.message,
                  status: x.status,
                  createdAt: _local(x.createdAt),
                  userId: x.user.id,
                  playerName: x.user.name,
                  bookingCode: x.booking?.code,
                  courtId: x.booking?.court.id,
                ))
            .toList();
      });

  Future<int> playerCount() => _guard(() async {
        final r = await _db.adminPlayers().ref().execute(fetchPolicy: QueryFetchPolicy.serverOnly);
        return r.data.users.length;
      });

  Future<List<ClosedHour>> closedHours() => _guard(() async {
        final r = await _db
            .adminClosedHours(from: dateOnly(DateTime.now()))
            .ref()
            .execute(fetchPolicy: QueryFetchPolicy.serverOnly);
        return r.data.blockedHours
            .map((x) => ClosedHour(x.id, x.date, x.hour, x.reason, x.court.id, x.court.name, x.openPlay != null))
            .toList();
      });

  Future<List<OpenPlaySession>> openPlays() => _guard(() async {
        final r = await _db
            .adminOpenPlays(from: dateOnly(DateTime.now()))
            .ref()
            .execute(fetchPolicy: QueryFetchPolicy.serverOnly);
        return r.data.openPlays
            .map((o) => OpenPlaySession(
                  id: o.id,
                  date: o.date,
                  startHour: o.startHour,
                  hours: o.hours,
                  maxPlayers: o.maxPlayers,
                  level: o.level,
                  pricePerHead: o.pricePerHead,
                  courtId: o.court.id,
                  courtName: o.court.name,
                  joins: o.openPlayJoins_on_openPlay.map((j) => OpenPlayJoin(j.user.name, j.heads, j.amount)).toList(),
                ))
            .toList();
      });

  Future<List<LiveAnnouncement>> announcements() => _guard(() async {
        final r = await _db.adminAnnouncements().ref().execute(fetchPolicy: QueryFetchPolicy.serverOnly);
        return r.data.announcements
            .map((a) => LiveAnnouncement(a.id, a.title, a.message, a.audience, _local(a.createdAt)))
            .toList();
      });

  Future<SummaryData> summary(DateTime from, DateTime to) => _guard(() async {
        final r = await _db
            .adminSummary(from: dateOnly(from), to: dateOnly(to))
            .ref()
            .execute(fetchPolicy: QueryFetchPolicy.serverOnly);
        return SummaryData(
          from: dateOnly(from),
          to: dateOnly(to),
          rows: r.data.bookings
              .map((b) => SummaryRow(
                    b.date,
                    b.startHour,
                    b.hours,
                    b.total,
                    b.court.id,
                    b.user?.id ?? (b.guestName == null ? null : 'guest:${b.guestName!.toLowerCase()}'),
                    b.user?.name ?? b.guestName ?? 'Walk-in',
                  ))
              .toList(),
          openPlay: r.data.openPlayJoins
              .map((j) => (date: j.openPlay.date, courtId: j.openPlay.court.id, heads: j.heads, amount: j.amount))
              .toList(),
        );
      });

  // ---------- booking actions ----------

  Future<void> checkIn(String id) => _guard(() => _db.adminCheckIn(id: id).execute());
  Future<void> undoCheckIn(String id) => _guard(() => _db.adminUndoCheckIn(id: id).execute());

  Future<void> setPayState(AdminBookingDetail b, PayState s, {String reason = 'Balance not paid'}) => _guard(() {
        switch (s) {
          case PayState.paid:
            return _db.adminMarkFullyPaid(id: b.id, total: b.total).execute();
          case PayState.pending:
            return _db.adminMarkPending(id: b.id, amountPaid: b.downPayment).execute();
          case PayState.cancelled:
            if (b.isWalkIn || b.userId == null) {
              return _db.adminCancelWalkIn(id: b.id, reason: reason).execute();
            }
            return _db
                .adminCancelUnpaid(
                  id: b.id,
                  userId: b.userId!,
                  reason: reason,
                  title: 'Booking cancelled',
                  body: '${b.code} · ${b.courtName} · ${shortDate(b.date)} was cancelled because the balance '
                      'wasn\'t paid. Contact the front desk if this is a mistake.',
                )
                .execute();
        }
      });

  Future<void> markBalancePaid(String id, int total) =>
      _guard(() => _db.adminMarkFullyPaid(id: id, total: total).execute());

  /// Receipt is valid: the booking is approved and the player gets the pass.
  Future<void> approvePayment(AdminBookingDetail b) => _guard(() => _db
      .adminApprovePayment(
        id: b.id,
        userId: b.userId!,
        title: 'Booking approved',
        body: '${b.code} · ${b.courtName} · ${shortDate(b.date)}, ${hourLabel(b.startHour)} – '
            '${hourLabel(b.startHour + b.hours)}. Your payment is confirmed. Show your QR pass at the front desk.',
      )
      .execute());

  /// Receipt is not valid: the booking is not approved and the hours open again.
  Future<void> rejectPayment(AdminBookingDetail b, String reason) => _guard(() => _db
      .adminRejectPayment(
        id: b.id,
        userId: b.userId!,
        reason: reason,
        title: 'Payment not approved',
        body: '${b.code} · ${b.courtName} · ${shortDate(b.date)} was not booked: $reason. '
            'If you already sent money, use Report a problem so Pickleball App can sort it out.',
      )
      .execute());

  /// Base64 JPEG the player uploaded, or null.
  Future<String?> receiptImage(String bookingId) => _guard(() async {
        final r = await _db.adminReceipt(bookingId: bookingId).ref().execute(fetchPolicy: QueryFetchPolicy.serverOnly);
        return r.data.receipts.isEmpty ? null : r.data.receipts.first.image;
      });

  Future<String?> reportPhoto(String id) => _guard(() async {
        final r = await _db.adminReportPhoto(id: id).ref().execute(fetchPolicy: QueryFetchPolicy.serverOnly);
        return r.data.report?.photo;
      });

  Future<void> savePaymentAccounts(PaymentAccounts a) => _guard(() => _db
      .adminSavePaymentAccounts()
      .accountName(a.accountName)
      .gcashNumber(a.gcashNumber)
      .mayaNumber(a.mayaNumber)
      .bankName(a.bankName)
      .bankAccount(a.bankAccount)
      .execute());

  Future<void> noShow(AdminBookingDetail b) => _guard(() => _db
      .adminNoShow(
        id: b.id,
        userId: b.userId!,
        title: 'Booking auto-cancelled',
        body: '${b.code} · ${b.courtName} · ${timeRange(b.startHour, b.hours)}: you were 30 minutes late and '
            'not checked in, so the court was opened for walk-ins.',
      )
      .execute());

  Future<void> cancelAndRefund(AdminBookingDetail b, String reason) => _guard(() {
        if (b.isWalkIn || b.userId == null) {
          return _db.adminCancelWalkIn(id: b.id, reason: reason).execute();
        }
        return _db
            .adminCancelAndRefund(
              id: b.id,
              userId: b.userId!,
              amount: b.amountPaid,
              reason: reason,
              title: 'Booking cancelled by Pickleball App',
              body: '${b.courtName} · ${shortDate(b.date)} · ${timeRange(b.startHour, b.hours)} '
                  '($reason). ${pesoExact(b.amountPaid)} is on its way back to your ${b.payMethodLabel}.',
            )
            .execute();
      });

  Future<void> decideRefund(RefundRequest r, {required bool approve}) => _guard(() => _db
      .adminDecideRefund(
        id: r.id,
        bookingId: r.bookingId!,
        userId: r.userId,
        status: approve ? 'refunded' : 'declined',
        bookingStatus: approve ? 'refunded' : 'cancelled',
        title: approve ? 'Refund approved' : 'Refund declined',
        body: approve
            ? '${pesoExact(r.amount)} for ${r.code} goes back to your account in 5–7 banking days.'
            : 'Your refund for ${r.code} was declined. Cancellations within 24 hours of a game are not refunded.',
      )
      .execute());

  Future<void> setReportStatus(PlayerReport r, String status) => _guard(() => _db
      .adminSetReportStatus(
        id: r.id,
        userId: r.userId,
        status: status,
        title: switch (status) {
          'fixed' => 'Report fixed',
          'in_review' => 'Report in review',
          _ => 'Report updated',
        },
        body: switch (status) {
          'fixed' => '${r.shortId} · ${r.categoryLabel}: the owner marked this as fixed. Thank you!',
          'in_review' => '${r.shortId} · ${r.categoryLabel}: the owner is checking this now.',
          _ => '${r.shortId} · ${r.categoryLabel}',
        },
      )
      .execute());

  // ---------- walk-ins and queue ----------

  Future<void> walkIn({
    required String courtId,
    required DateTime date,
    required int startHour,
    required int hours,
    required String name,
    String? phone,
    required String payMethod,
    required int total,
  }) =>
      _guard(() {
        final d = dateOnly(date);
        final code = 'EMB-${d.month.toString().padLeft(2, '0')}${d.day.toString().padLeft(2, '0')}-'
            'W${_random.nextInt(1000).toString().padLeft(3, '0')}';
        final ph = (phone == null || phone.trim().isEmpty) ? null : phone.trim();
        switch (hours) {
          case 1:
            return _db
                .adminWalkIn1(code: code, courtId: courtId, date: d, h1: startHour, name: name, payMethod: payMethod, total: total)
                .phone(ph)
                .execute();
          case 2:
            return _db
                .adminWalkIn2(
                    code: code, courtId: courtId, date: d, h1: startHour, h2: startHour + 1,
                    name: name, payMethod: payMethod, total: total)
                .phone(ph)
                .execute();
          default:
            return _db
                .adminWalkIn3(
                    code: code, courtId: courtId, date: d, h1: startHour, h2: startHour + 1, h3: startHour + 2,
                    name: name, payMethod: payMethod, total: total)
                .phone(ph)
                .execute();
        }
      });

  Future<void> cancelWalkIn(String id) =>
      _guard(() => _db.adminCancelWalkIn(id: id, reason: 'Removed at the desk').execute());

  Future<void> queueAdd(String name, String? phone, int hours) => _guard(() => _db
      .adminQueueAdd(name: name, hours: hours, date: dateOnly(DateTime.now()))
      .phone((phone == null || phone.trim().isEmpty) ? null : phone.trim())
      .execute());

  Future<void> queueSetStatus(String id, String status) =>
      _guard(() => _db.adminQueueSetStatus(id: id, status: status).execute());

  // ---------- closing hours, prices, open play, announcements ----------

  Future<void> blockHours(String courtId, DateTime date, List<int> hours, String reason) => _guard(
      () => _db.adminBlockHours(courtId: courtId, date: dateOnly(date), hours: hours, reason: reason).execute());

  Future<void> unblock(List<String> ids) => _guard(() => _db.adminUnblockHours(ids: ids).execute());

  Future<void> savePrices(List<int> r) => _guard(() => _db
      .adminSavePrices(rateMorning: r[0], rateMidday: r[1], rateAfternoon: r[2], rateEvening: r[3])
      .execute());

  Future<void> setOpenPlayPrice(int price) => _guard(() => _db.adminSetOpenPlayPrice(price: price).execute());

  /// Returns false when one of the hours is already booked.
  Future<bool> createOpenPlay({
    required String courtId,
    required DateTime date,
    required int startHour,
    required int hours,
    required int maxPlayers,
    required String level,
    required int price,
  }) =>
      _guard(() async {
        final r = await _db
            .adminCreateOpenPlay(
              courtId: courtId,
              date: dateOnly(date),
              startHour: startHour,
              hours: hours,
              maxPlayers: maxPlayers,
              level: level,
              price: price,
            )
            .execute();
        return (r.data.execute_ ?? 0) > 0;
      });

  Future<void> cancelOpenPlay(String id) => _guard(() => _db.adminCancelOpenPlay(id: id).execute());

  Future<void> announce({required String title, required String message, required bool todayOnly}) =>
      _guard(() => todayOnly
          ? _db.adminAnnounceToday(title: title, message: message, date: dateOnly(DateTime.now())).execute()
          : _db.adminAnnounceAll(title: title, message: message).execute());

  Future<void> removeAnnouncement(String id) => _guard(() => _db.adminRemoveAnnouncement(id: id).execute());

  Future<T> _guard<T>(Future<T> Function() run) async {
    try {
      return await run();
    } catch (e) {
      final s = e.toString().toLowerCase();
      if (s.contains('permission_denied') && s.contains('@auth') || s.contains('unauthenticated')) {
        throw RepositoryFailure('This account is not the owner.');
      }
      if (s.contains('unique') || s.contains('already_exists')) {
        throw RepositoryFailure('One of those hours was just taken. Refresh and pick another time.');
      }
      final m = RegExp(r'"message":"([^"(]+)').firstMatch(e.toString())?.group(1) ??
          RegExp(r'message:\s*([^(\n]+)').firstMatch(e.toString())?.group(1);
      if (m != null && m.trim().isNotEmpty && !m.contains('SQL')) throw RepositoryFailure(m.trim());
      throw RepositoryFailure.from(e);
    }
  }
}
