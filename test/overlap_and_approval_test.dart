// Overlapping hours can't be picked, and paid bookings wait for approval.
import 'package:ember_app/core/formatters.dart';
import 'package:ember_app/models/availability.dart';
import 'package:ember_app/models/booking.dart';
import 'package:ember_app/models/pricing.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final p = Pricing.fallback;
  final tomorrow = dateOnly(DateTime.now()).add(const Duration(days: 1));

  // Someone already paid for 8 PM on Court 1.
  final day = DayAvailability(
    date: tomorrow,
    locked: [LockedHour(courtId: 'c1', hour: 20, status: 'paid', holdExpiresAt: DateTime(2000))],
    blocked: const [],
  );
  SlotState at(int hour, int hours, {String court = 'c1'}) =>
      day.slotsFor(courtId: court, hours: hours, pricing: p).firstWhere((s) => s.hour == hour).state;

  group('No overlapping hours', () {
    test('7 PM for 3 hours is refused when 8 PM is booked', () {
      expect(at(19, 3), SlotState.nextHourTaken);
      expect(at(19, 2), SlotState.nextHourTaken);
    });

    test('7 PM for 1 hour still fits, and 8 PM itself shows as booked', () {
      expect(at(19, 1), SlotState.open);
      expect(at(20, 1), SlotState.booked);
    });

    test('9 PM for 3 hours runs past closing', () {
      expect(at(21, 3), SlotState.tooLate);
    });

    test('the other court is not affected', () {
      expect(at(19, 3, court: 'c2'), SlotState.open);
    });

    test('an expired hold no longer blocks the hour', () {
      final d = DayAvailability(
        date: tomorrow,
        locked: [LockedHour(courtId: 'c1', hour: 20, status: 'holding', holdExpiresAt: DateTime(2000))],
        blocked: const [],
      );
      expect(d.slotsFor(courtId: 'c1', hours: 3, pricing: p).firstWhere((s) => s.hour == 19).state, SlotState.open);
    });
  });

  group('Payment approval', () {
    Booking b({String status = 'paid', bool waiting = false}) => Booking(
          id: 'b', code: 'EMB-1', courtId: 'c1', courtName: 'Court 1', date: tomorrow, startHour: 18, hours: 2,
          players: 4, paddles: 0, note: null, courtTotal: 1000, paddleTotal: 0, total: 1000, status: status,
          payMethod: 'gcash', payOption: 'half', amountPaid: 500, receiptNo: null, paidAt: DateTime.now(),
          rescheduleCount: 0, cancelledAt: null, awaitingApproval: waiting,
        );

    test('paid in the app but not approved yet', () {
      final x = b(waiting: true);
      expect(x.statusLabel, 'Waiting for approval');
      expect(x.isActive, isTrue, reason: 'the hours stay reserved');
    });

    test('approved down payment shows 50% paid', () {
      expect(b().statusLabel, '50% paid');
    });

    test('rejected payment', () {
      final x = b(status: 'rejected');
      expect(x.statusLabel, 'Payment rejected');
      expect(x.isActive, isFalse, reason: 'the hours are released');
    });
  });
}
