import 'dart:math';

import 'package:firebase_data_connect/firebase_data_connect.dart';

import '../../dataconnect_generated/ember.dart';
import '../../models/app_user.dart';
import '../../models/availability.dart';
import '../../models/booking.dart';
import '../../models/booking_draft.dart';
import '../../models/court.dart';
import '../../models/player.dart';
import '../../models/pricing.dart';

/// The only class that talks to Data Connect. It turns generated SDK types
/// into the app's own models, so views and view models stay independent of
/// the database.
class EmberRepository {
  EmberRepository(this._db);
  final EmberConnector _db;
  final _random = Random();

  // ---------- Catalog ----------

  PaymentAccounts accounts = PaymentAccounts.empty;

  Future<Pricing> getPricing() async {
    final s = (await _db.getSettings().ref().execute(fetchPolicy: QueryFetchPolicy.serverOnly)).data.settings;
    if (s == null) return Pricing.fallback;
    accounts = PaymentAccounts(
      accountName: s.accountName,
      gcashNumber: s.gcashNumber,
      mayaNumber: s.mayaNumber,
      bankName: s.bankName,
      bankAccount: s.bankAccount,
    );
    return Pricing(
      rateMorning: s.rateMorning,
      rateMidday: s.rateMidday,
      rateAfternoon: s.rateAfternoon,
      rateEvening: s.rateEvening,
      downPaymentPercent: s.downPaymentPercent,
      openPlayPrice: s.openPlayPrice,
      openHour: s.openHour,
      closeHour: s.closeHour,
      paddleFee: s.paddleFee,
      holdMinutes: s.holdMinutes,
      maxHours: s.maxHours,
    );
  }

  Future<List<Court>> listCourts() async {
    final res = await _db.listCourts().execute();
    return res.data.courts
        .map((c) => Court(
              id: c.id,
              number: c.number,
              name: c.name,
              description: c.description,
              details: c.details,
            ))
        .toList();
  }

  Future<DayAvailability> dayAvailability(DateTime date) async {
    final res = await _db
        .dayAvailability(date: date)
        .ref()
        .execute(fetchPolicy: QueryFetchPolicy.serverOnly);
    return DayAvailability(
      date: date,
      locked: res.data.bookingHours
          .map((b) => LockedHour(
                courtId: b.court.id,
                hour: b.hour,
                status: b.booking.status,
                holdExpiresAt: b.booking.holdExpiresAt.toDateTime().toLocal(),
              ))
          .toList(),
      blocked: res.data.blockedHours
          .map((b) => BlockedSlot(b.court.id, b.hour, b.reason))
          .toList(),
    );
  }

  Future<Announcement?> latestAnnouncement() async {
    final list = (await _db.latestAnnouncement().execute()).data.announcements;
    if (list.isEmpty) return null;
    final a = list.first;
    return Announcement(a.title, a.message, a.createdAt.toDateTime().toLocal());
  }

  // ---------- Account ----------

  Future<AppUser?> getMe() async {
    final res = await _db
        .getMe()
        .ref()
        .execute(fetchPolicy: QueryFetchPolicy.serverOnly);
    final u = res.data.user;
    if (u == null) return null;
    return AppUser(
      id: u.id,
      name: u.name,
      email: u.email,
      phone: u.phone,
      role: u.role,
      privacyAcceptedAt: u.privacyAcceptedAt?.toDateTime().toLocal(),
      reminderHours: u.reminderHours,
      gameReminders: u.gameReminders,
      courtUpdates: u.courtUpdates,
    );
  }

  Future<void> upsertMe({required String name, required String email, String? phone}) =>
      _guard(() => _db.upsertMe(name: name, email: email).phone(phone).execute());

  Future<void> acceptPrivacy() => _guard(() => _db.acceptPrivacy().execute());

  Future<void> updateNotificationPrefs({required int reminderHours, required bool gameReminders, required bool courtUpdates}) =>
      _guard(() => _db
          .updateNotificationPrefs(reminderHours: reminderHours, gameReminders: gameReminders, courtUpdates: courtUpdates)
          .execute());

  Future<void> updateProfile({required String name, String? phone}) =>
      _guard(() => _db.updateProfile(name: name).phone(phone).execute());

  // ---------- Booking ----------

  /// Holds the slot for 10 minutes. Throws [SlotTakenFailure] when someone
  /// else locked one of the hours first.
  Future<void> holdBooking(BookingDraft d, Pricing p) async {
    final hours = d.lockedHours;
    Object? lastError;
    // Retry once in case the random booking code collides.
    for (var attempt = 0; attempt < 2; attempt++) {
      final code = _newCode(d.date);
      try {
        final String id;
        switch (hours.length) {
          case 1:
            final r = await _db
                .holdBooking1(
                  code: code, courtId: d.court.id, date: d.date, h1: hours[0],
                  players: d.players, paddles: d.paddles,
                  courtTotal: d.courtTotal(p), paddleTotal: d.paddleTotal(p), total: d.total(p),
                )
                .note(d.note)
                .execute();
            id = r.data.booking_insert.id;
          case 2:
            final r = await _db
                .holdBooking2(
                  code: code, courtId: d.court.id, date: d.date, h1: hours[0], h2: hours[1],
                  players: d.players, paddles: d.paddles,
                  courtTotal: d.courtTotal(p), paddleTotal: d.paddleTotal(p), total: d.total(p),
                )
                .note(d.note)
                .execute();
            id = r.data.booking_insert.id;
          default:
            final r = await _db
                .holdBooking3(
                  code: code, courtId: d.court.id, date: d.date,
                  h1: hours[0], h2: hours[1], h3: hours[2],
                  players: d.players, paddles: d.paddles,
                  courtTotal: d.courtTotal(p), paddleTotal: d.paddleTotal(p), total: d.total(p),
                )
                .note(d.note)
                .execute();
            id = r.data.booking_insert.id;
        }
        d
          ..bookingId = id
          ..code = code
          ..holdExpiresAt = DateTime.now().add(Duration(minutes: p.holdMinutes));
        return;
      } catch (e) {
        lastError = e;
        // ignore: avoid_print
        print('EMBER holdBooking failed: $e');
        final s = e.toString().toLowerCase();
        // Only the random booking code clashing is worth one retry.
        final codeClash = s.contains('booking_code') || (s.contains('code') && s.contains('unique') && !s.contains('hour'));
        if (!codeClash) break;
      }
    }
    final s = lastError.toString().toLowerCase();
    // An hour really was taken: the (court, date, hour) unique key refused it.
    if (s.contains('booking_hour') || s.contains('duplicate key') || s.contains('unique constraint')) {
      throw SlotTakenFailure(lastError);
    }
    // Anything else (closed hour, sign-in, network…): show the real reason.
    throw RepositoryFailure.from(lastError!);
  }

  Future<void> updateHold(BookingDraft d, Pricing p) => _guard(() => _db
      .updateHold(
        id: d.bookingId!,
        players: d.players,
        paddles: d.paddles,
        paddleTotal: d.paddleTotal(p),
        total: d.total(p),
      )
      .note(d.note)
      .execute());

  /// BR-05: submit the 50% (or full) payment with the receipt screenshot.
  /// The hours stay reserved while the owner checks the receipt and approves.
  Future<void> submitPayment(BookingDraft d, Pricing p,
      {required String method, required bool full, required String receiptBase64}) async {
    final amount = full ? d.total(p) : p.downPayment(d.total(p));
    final label = switch (method) { 'gcash' => 'GCash', 'maya' => 'Maya', _ => 'bank transfer' };
    await _guard(() => _db
        .submitPayment(
          id: d.bookingId!,
          payMethod: method,
          payOption: full ? 'full' : 'half',
          amountPaid: amount,
          image: receiptBase64,
          title: 'Payment sent · waiting for approval',
          body: '₱$amount${full ? '' : ' (50%)'} via $label · ${d.code}. Your time is reserved while Pickleball App checks your '
              "receipt. You'll get your QR pass once it's approved.",
        )
        .execute());
  }

  Future<void> releaseHold(String bookingId) =>
      _guard(() => _db.releaseHold(id: bookingId).execute());

  Future<List<Booking>> myBookings() async {
    final res = await _db
        .myBookings()
        .ref()
        .execute(fetchPolicy: QueryFetchPolicy.serverOnly);
    return res.data.bookings
        .map((b) => Booking(
              id: b.id,
              code: b.code,
              courtId: b.court.id,
              courtName: b.court.name,
              date: b.date,
              startHour: b.startHour,
              hours: b.hours,
              players: b.players,
              paddles: b.paddles,
              note: b.note,
              courtTotal: b.courtTotal,
              paddleTotal: b.paddleTotal,
              total: b.total,
              status: b.status,
              payMethod: b.payMethod,
              payOption: b.payOption,
              amountPaid: b.amountPaid,
              receiptNo: b.receiptNo,
              paidAt: b.paidAt?.toDateTime().toLocal(),
              lateNotice: b.lateNotice,
              checkedInAt: b.checkedInAt?.toDateTime().toLocal(),
              rescheduleCount: b.rescheduleCount,
              cancelledAt: b.cancelledAt?.toDateTime().toLocal(),
              cancelReason: b.cancelReason,
              awaitingApproval: b.receiptUrl != null && b.receiptCheckedAt == null,
              refundStatus: b.refunds_on_booking.isEmpty ? null : b.refunds_on_booking.last.status,
              refundAmount: b.refunds_on_booking.fold(0, (s, r) => s + (r.status == 'not_eligible' ? 0 : r.amount)),
            ))
        .toList();
  }

  Future<void> cancelBooking(Booking b, String reason) => _guard(() => _db
      .cancelBooking(
        id: b.id,
        reason: reason,
        refundAmount: b.refundable ? b.amountPaid : 0,
        refundStatus: b.refundable ? 'waiting' : 'not_eligible',
      )
      .execute());

  /// BR-08: move to a new court/date/time once. A cheaper slot lowers the
  /// total and requests the overpaid amount back; a pricier one costs nothing extra.
  Future<int> reschedule(Booking b, Pricing p, {required String courtId, required DateTime date, required int startHour}) =>
      _guard(() async {
        final courtTotal = p.courtTotal(startHour, b.hours);
        final newTotal = (courtTotal + b.paddleTotal) < b.total ? courtTotal + b.paddleTotal : b.total;
        final refund = (b.amountPaid - newTotal).clamp(0, b.amountPaid);
        switch (b.hours) {
          case 1:
            await _db
                .rescheduleBooking1(id: b.id, courtId: courtId, date: date, h1: startHour, courtTotal: courtTotal, total: newTotal)
                .execute();
          case 2:
            await _db
                .rescheduleBooking2(
                    id: b.id, courtId: courtId, date: date, h1: startHour, h2: startHour + 1, courtTotal: courtTotal, total: newTotal)
                .execute();
          default:
            await _db
                .rescheduleBooking3(
                    id: b.id, courtId: courtId, date: date, h1: startHour, h2: startHour + 1, h3: startHour + 2,
                    courtTotal: courtTotal, total: newTotal)
                .execute();
        }
        if (refund > 0) await _db.requestRescheduleRefund(bookingId: b.id, amount: refund).execute();
        return refund;
      });

  Future<void> setLateNotice(String bookingId, bool late) =>
      _guard(() => _db.setLateNotice(id: bookingId, late: late).execute());

  // ---------- Help ----------

  Future<void> sendReport({required String category, required String message, String? bookingId, String? photo}) =>
      _guard(() => _db.sendReport(category: category, message: message).bookingId(bookingId).photo(photo).execute());

  Future<List<MyReport>> myReports() => _guard(() async {
        final r = await _db.myReports().ref().execute(fetchPolicy: QueryFetchPolicy.serverOnly);
        return r.data.reports
            .map((x) => MyReport(x.id, x.category, x.message, x.status, x.createdAt.toDateTime().toLocal(), x.booking?.code))
            .toList();
      });

  Future<void> sendFeedback({required int rating, required List<String> tags, String? message}) => _guard(() => _db
      .sendFeedback(rating: rating)
      .tags(tags)
      .message(message == null || message.trim().isEmpty ? null : message.trim())
      .execute());

  // ---------- Open play and walk-in queue ----------

  Future<List<OpenPlaySlot>> openPlays() => _guard(() async {
        final now = DateTime.now();
        final r = await _db
            .publicOpenPlays(from: DateTime(now.year, now.month, now.day))
            .ref()
            .execute(fetchPolicy: QueryFetchPolicy.serverOnly);
        return r.data.openPlays
            .map((o) => OpenPlaySlot(
                  id: o.id,
                  date: o.date,
                  startHour: o.startHour,
                  hours: o.hours,
                  maxPlayers: o.maxPlayers,
                  level: o.level,
                  pricePerHead: o.pricePerHead,
                  courtName: o.court.name,
                  joined: o.openPlayJoins_on_openPlay.fold(0, (s, j) => s + j.heads),
                ))
            .toList();
      });

  Future<List<MyOpenPlayJoin>> myOpenPlayJoins() => _guard(() async {
        final r = await _db.myOpenPlayJoins().ref().execute(fetchPolicy: QueryFetchPolicy.serverOnly);
        return r.data.openPlayJoins
            .map((j) => MyOpenPlayJoin(j.id, j.heads, j.amount, j.openPlay.date, j.openPlay.startHour, j.openPlay.hours,
                j.openPlay.court.name, j.openPlay.status))
            .toList();
      });

  /// Returns false when the session filled up first.
  Future<bool> joinOpenPlay(OpenPlaySlot o, {required int heads, required String method, required String receiptBase64}) =>
      _guard(() async {
        final r = await _db
            .joinOpenPlay(openPlayId: o.id, heads: heads, amount: heads * o.pricePerHead, payMethod: method, image: receiptBase64)
            .execute();
        return (r.data.execute_ ?? 0) > 0;
      });

  Future<List<QueueSpot>> queue() => _guard(() async {
        final now = DateTime.now();
        final r = await _db
            .publicQueue(date: DateTime(now.year, now.month, now.day))
            .ref()
            .execute(fetchPolicy: QueryFetchPolicy.serverOnly);
        return r.data.queueEntries.map((q) => QueueSpot(q.id, q.name, q.hours, q.arrivedAt.toDateTime().toLocal())).toList();
      });

  // ---------- Privacy (RA 10173) ----------

  /// Everything Ember keeps about this player.
  Future<Map<String, dynamic>> myData() => _guard(() async {
        final r = await _db.myData().ref().execute(fetchPolicy: QueryFetchPolicy.serverOnly);
        return r.data.toJson();
      });

  Future<void> deleteMyAccount() => _guard(() => _db.deleteMyAccount().execute());

  // ---------- Notifications ----------

  Future<List<AppNotification>> myNotifications() async {
    final res = await _db
        .myNotifications()
        .ref()
        .execute(fetchPolicy: QueryFetchPolicy.serverOnly);
    return res.data.notifications
        .map((n) => AppNotification(
              id: n.id,
              kind: n.kind,
              title: n.title,
              body: n.body,
              read: n.read,
              createdAt: n.createdAt.toDateTime().toLocal(),
            ))
        .toList();
  }

  Future<void> markAllNotificationsRead() =>
      _guard(() => _db.markAllNotificationsRead().execute());

  // ---------- helpers ----------

  /// EMB-MMDD-NNNN, e.g. EMB-1031-0042
  String _newCode(DateTime date) {
    final mm = date.month.toString().padLeft(2, '0');
    final dd = date.day.toString().padLeft(2, '0');
    final n = _random.nextInt(10000).toString().padLeft(4, '0');
    return 'EMB-$mm$dd-$n';
  }

  Future<T> _guard<T>(Future<T> Function() run) async {
    try {
      return await run();
    } catch (e) {
      throw RepositoryFailure.from(e);
    }
  }
}

class RepositoryFailure implements Exception {
  RepositoryFailure(this.message);
  final String message;

  /// Pulls the human message out of a Data Connect error (e.g. a @check
  /// message like "Your 10-minute hold ran out…").
  factory RepositoryFailure.from(Object e) {
    final raw = e.toString();
    final match = RegExp(r'message:\s*"?([^"\n}]+)').firstMatch(raw);
    if (raw.contains('hold ran out')) {
      return RepositoryFailure('Your 10-minute hold ran out. The court is not booked.');
    }
    if (raw.contains("can't be cancelled")) {
      return RepositoryFailure("This booking can't be cancelled.");
    }
    if (raw.toLowerCase().contains('unavailable') ||
        raw.toLowerCase().contains('socket') ||
        raw.toLowerCase().contains('network')) {
      return RepositoryFailure('Can\'t reach Pickleball App right now. Check your internet.');
    }
    return RepositoryFailure(match?.group(1)?.trim() ?? 'Something went wrong. Please try again.');
  }

  @override
  String toString() => message;
}

class SlotTakenFailure implements Exception {
  SlotTakenFailure(this.cause);
  final Object? cause;
  @override
  String toString() =>
      'Someone just took one of those hours. Pick another start time.';
}
