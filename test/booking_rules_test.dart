import 'package:ember_app/core/formatters.dart';
import 'package:ember_app/models/availability.dart';
import 'package:ember_app/models/booking_draft.dart';
import 'package:ember_app/models/court.dart';
import 'package:ember_app/models/pricing.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  // Rates for the four bands: 400 / 350 / 450 / 500, open 6 AM–10 PM
  const p = Pricing.fallback;
  const c1 = 'court-1';
  final date = DateTime(2030, 10, 31);
  final morning = DateTime(2030, 10, 31, 0, 1); // nothing has started yet

  LockedHour paid(int h) => LockedHour(
      courtId: c1, hour: h, status: 'paid', holdExpiresAt: DateTime(2030));

  SlotState stateAt(DayAvailability day, int hour, int hours) => day
      .slotsFor(courtId: c1, hours: hours, pricing: p, now: morning)
      .firstWhere((s) => s.hour == hour)
      .state;

  group('fair booking rule (proposal slide 5)', () {
    final day = DayAvailability(date: date, locked: [paid(14)], blocked: const []);

    test('a booked hour shows Booked', () {
      expect(stateAt(day, 14, 1), SlotState.booked);
    });

    test('a 2-hour start is open only if the next hour is free too', () {
      expect(stateAt(day, 13, 2), SlotState.nextHourTaken);
      expect(stateAt(day, 15, 2), SlotState.open);
    });

    test('3 hours from noon overlaps 2 PM', () {
      expect(stateAt(day, 12, 3), SlotState.nextHourTaken);
      expect(stateAt(day, 11, 3), SlotState.open);
    });

    test('cannot run past closing time', () {
      expect(stateAt(day, 21, 1), SlotState.open);
      expect(stateAt(day, 21, 2), SlotState.tooLate);
      expect(stateAt(day, 20, 3), SlotState.tooLate);
    });

    test('other court is unaffected', () {
      final s = day.slotsFor(courtId: 'court-2', hours: 1, pricing: p, now: morning);
      expect(s.every((x) => x.isOpen), isTrue);
    });
  });

  group('holds', () {
    test('an active hold blocks the hour, an expired one does not', () {
      final now = DateTime(2030, 10, 31, 8);
      final day = DayAvailability(date: date, locked: [
        LockedHour(courtId: c1, hour: 10, status: 'holding', holdExpiresAt: now.add(const Duration(minutes: 5))),
        LockedHour(courtId: c1, hour: 11, status: 'holding', holdExpiresAt: now.subtract(const Duration(minutes: 1))),
      ], blocked: const []);
      final slots = day.slotsFor(courtId: c1, hours: 1, pricing: p, now: now);
      expect(slots.firstWhere((s) => s.hour == 10).state, SlotState.booked);
      expect(slots.firstWhere((s) => s.hour == 11).state, SlotState.open);
    });
  });

  test('closed hours and past hours', () {
    final day = DayAvailability(
        date: date, locked: const [], blocked: const [BlockedSlot(c1, 9, 'maintenance')]);
    final at10 = DateTime(2030, 10, 31, 10, 30);
    final slots = day.slotsFor(courtId: c1, hours: 1, pricing: p, now: at10);
    expect(slots.firstWhere((s) => s.hour == 9).state, SlotState.past);
    expect(slots.firstWhere((s) => s.hour == 10).state, SlotState.past);
    expect(slots.firstWhere((s) => s.hour == 11).state, SlotState.open);
    expect(stateAt(day, 9, 1), SlotState.closed);
    expect(stateAt(day, 8, 2), SlotState.nextHourTaken);
  });

  group('pricing', () {
    test('four time frames (BR-04)', () {
      expect(p.rateFor(6), 400);
      expect(p.rateFor(9), 400);
      expect(p.rateFor(10), 350);
      expect(p.rateFor(13), 350);
      expect(p.rateFor(14), 450);
      expect(p.rateFor(17), 450);
      expect(p.rateFor(18), 500);
      expect(p.rateFor(21), 500);
      expect(p.courtTotal(17, 2), 950); // 5 PM afternoon + 6 PM evening
      expect(p.courtTotal(9, 2), 750); // 9 AM morning + 10 AM midday
    });

    test('50% down payment rounds up', () {
      expect(p.downPayment(950), 475);
      expect(p.downPayment(351), 176);
    });

    test('review total adds paddles', () {
      final d = BookingDraft(
        court: const Court(id: c1, number: 1, name: 'Court 1', description: ''),
        date: date, startHour: 7, hours: 2, paddles: 2,
      );
      expect(d.total(p), 960); // 2 × ₱400 morning + 2 × ₱80 paddles
      expect(d.lockedHours, [7, 8]);
      expect(d.rateLine(p), '2 hrs × ₱400');
    });
  });

  test('time labels', () {
    expect(timeRange(18, 2), '6:00–8:00 PM');
    expect(timeRange(11, 2), '11:00 AM–1:00 PM');
    expect(hourLabel(12), '12 PM');
    expect(countdown(const Duration(seconds: 108)), '1:48');
  });
}
