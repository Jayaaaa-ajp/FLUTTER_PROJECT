import 'package:ember_app/models/admin.dart';
import 'package:ember_app/models/pricing.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final date = DateTime(2030, 10, 31);
  final morning = DateTime(2030, 10, 31, 0, 5);
  const p = Pricing.fallback;

  AdminSlotBooking booking(String court, int start, int hours,
          {String status = 'paid', DateTime? holdUntil, int? amountPaid, String source = 'online'}) =>
      AdminSlotBooking(
        id: 'b$court$start',
        code: 'EMB',
        courtId: court,
        startHour: start,
        hours: hours,
        players: 4,
        paddles: 0,
        total: 500 * hours,
        amountPaid: amountPaid ?? 500 * hours,
        payOption: amountPaid == null ? 'full' : 'half',
        payMethod: 'gcash',
        status: status,
        holdExpiresAt: holdUntil ?? DateTime(2030),
        source: source,
        userId: source == 'walk_in' ? null : 'u$start',
        playerName: 'P$start',
        phone: null,
        receiptUrl: amountPaid == null ? null : 'r.jpg',
        receiptCheckedAt: null,
        lateNotice: false,
      );

  test('schedule cells: booked spans every hour, holds expire, closed and past', () {
    final s = AdminDaySchedule(date: date, bookings: [
      booking('c1', 18, 2),
      booking('c2', 10, 1, status: 'holding', holdUntil: DateTime(2030, 10, 31, 0, 10)),
    ], blocked: const [AdminBlocked('x', 'c1', 9, 'maintenance')]);

    expect(s.cell('c1', 18, 500, now: morning).kind, CellKind.booked);
    expect(s.cell('c1', 19, 500, now: morning).kind, CellKind.booked);
    expect(s.cell('c1', 20, 500, now: morning).kind, CellKind.open);
    expect(s.cell('c1', 9, 400, now: morning).kind, CellKind.closed);
    expect(s.cell('c2', 10, 400, now: morning).kind, CellKind.holding);
    expect(s.cell('c2', 10, 400, now: DateTime(2030, 10, 31, 0, 30)).kind, CellKind.open,
        reason: 'expired hold no longer blocks');
    expect(s.cell('c1', 8, 400, now: DateTime(2030, 10, 31, 12)).kind, CellKind.past);
  });

  test('dashboard totals, balances due and walk-ins', () {
    final s = AdminDaySchedule(date: date, bookings: [
      booking('c1', 18, 2, amountPaid: 500), // 50% paid
      booking('c2', 8, 1, status: 'checked_in'),
      booking('c2', 10, 1, status: 'holding'),
      booking('c2', 14, 1, source: 'walk_in'),
    ], blocked: const []);
    expect(s.revenue, 2000);
    expect(s.hoursBooked, 4);
    expect(s.hoursFor('c2'), 2);
    expect(s.distinctPlayers, 2, reason: 'walk-ins have no account');
    expect(s.balancesDue.map((b) => b.balance), [500]);
    expect(s.walkIns.length, 1);
  });

  group('walk-in queue (first come, first served)', () {
    test('each player gets the earliest free time that fits, in arrival order', () {
      final s = AdminDaySchedule(
        date: date,
        bookings: [booking('c1', 6, 2), booking('c2', 6, 1)],
        blocked: const [],
        queue: [
          QueuedPlayer('q1', 'Ana', null, 2, DateTime(2030)),
          QueuedPlayer('q2', 'Ben', null, 1, DateTime(2030)),
          QueuedPlayer('q3', 'Cy', null, 1, DateTime(2030)),
        ],
      );
      final plans = s.queuePlans(['c1', 'c2'], p, now: morning);
      // c1 is booked 6–8, c2 is booked 6–7.
      expect((plans['q1']!.courtId, plans['q1']!.startHour), ('c2', 7)); // c2 7–9
      expect((plans['q2']!.courtId, plans['q2']!.startHour), ('c1', 8)); // first free 1 hr
      expect((plans['q3']!.courtId, plans['q3']!.startHour), ('c1', 9));
      expect(s.cell('c2', 8, 400, now: morning, plans: plans).kind, CellKind.queued);
    });

    test('no plan when nothing fits', () {
      final s = AdminDaySchedule(
        date: date,
        bookings: const [],
        blocked: [for (var h = 6; h < 22; h++) ...[AdminBlocked('a$h', 'c1', h, 'holiday'), AdminBlocked('b$h', 'c2', h, 'holiday')]],
        queue: [QueuedPlayer('q1', 'Ana', null, 1, DateTime(2030))],
      );
      expect(s.queuePlans(['c1', 'c2'], p, now: morning)['q1'], isNull);
    });
  });

  AdminBookingDetail detail({String status = 'paid', int amountPaid = 500, bool late = false, String source = 'online'}) =>
      AdminBookingDetail(
        id: 'b', code: 'EMB', date: date, startHour: 18, hours: 2, players: 4, paddles: 0, note: null,
        courtTotal: 1000, paddleTotal: 0, total: 1000, amountPaid: amountPaid, payOption: 'half', status: status,
        payMethod: 'gcash', receiptNo: null, receiptUrl: null, receiptCheckedAt: null, balancePaidAt: null,
        lateNotice: late, paidAt: null, cancelledAt: null, cancelReason: null, checkedInAt: null, source: source,
        courtName: 'Court 1', userId: source == 'walk_in' ? null : 'u', playerName: 'Miguel Santos',
        phone: '+63 917 555 0142', email: 'm@x.ph',
      );

  test('payment state follows amount paid and status', () {
    expect(detail().payState, PayState.pending);
    expect(detail(amountPaid: 1000).payState, PayState.paid);
    expect(detail(status: 'no_show').payState, PayState.cancelled);
    expect(detail().balance, 500);
    expect(detail().downPayment, 500);
  });

  test('30-minute late rule (BR-11)', () {
    final b = detail();
    expect(b.canNoShow(DateTime(2030, 10, 31, 18, 29)), isFalse);
    expect(b.canNoShow(DateTime(2030, 10, 31, 18, 30)), isTrue);
    expect(detail(late: true).canNoShow(DateTime(2030, 10, 31, 19)), isFalse, reason: 'late notice keeps the court');
    expect(detail(status: 'checked_in').canNoShow(DateTime(2030, 10, 31, 19)), isFalse);
    expect(detail(source: 'walk_in').canNoShow(DateTime(2030, 10, 31, 19)), isFalse);
    expect(b.maskedPhone, '+63 917 ••• 0142');
  });

  RefundRequest refund(DateTime cancelledAt) => RefundRequest(
        id: 'r', amount: 500, reason: 'x', status: 'waiting', createdAt: cancelledAt,
        userId: 'u', playerName: 'Miguel', bookingId: 'b', code: 'EMB', courtName: 'Court 1',
        date: DateTime(2030, 11, 2), startHour: 18, hours: 1, cancelledAt: cancelledAt, openPlay: false,
      );

  test('refund policy hint follows the 24-hour rule', () {
    expect(refund(DateTime(2030, 10, 29, 14)).policyAllowsRefund, isTrue);
    expect(refund(DateTime(2030, 10, 29, 14)).noticeText, '4 days before');
    expect(refund(DateTime(2030, 11, 2, 15)).policyAllowsRefund, isFalse);
    expect(refund(DateTime(2030, 11, 2, 15)).noticeText, '3 hrs before');
  });
}
