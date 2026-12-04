// Tap-to-pick hours on step 1: tap a start, tap the next hours to add
// time, at most 3 hours, and going back from step 2 doesn't block a re-pick.
import 'dart:async';

import 'package:ember_app/core/formatters.dart';
import 'package:ember_app/data/repositories/ember_repository.dart';
import 'package:ember_app/models/availability.dart';
import 'package:ember_app/models/booking_draft.dart';
import 'package:ember_app/models/court.dart';
import 'package:ember_app/models/pricing.dart';
import 'package:ember_app/view_models/booking_flow_view_model.dart';
import 'package:flutter_test/flutter_test.dart';

const _courts = [Court(id: 'c1', number: 1, name: 'Court 1', description: '')];

/// 7 PM is booked. Release is slow so we can test the back-then-repick race.
class _Repo implements EmberRepository {
  final held = <int>{};
  Completer<void>? releaseGate;

  @override
  Future<DayAvailability> dayAvailability(DateTime date) async => DayAvailability(
        date: dateOnly(date),
        locked: [LockedHour(courtId: 'c1', hour: 19, status: 'paid', holdExpiresAt: DateTime(2000))],
        blocked: const [],
      );

  @override
  Future<void> holdBooking(BookingDraft d, Pricing p) async {
    if (d.lockedHours.any(held.contains)) throw SlotTakenFailure(null);
    held.addAll(d.lockedHours);
    d
      ..bookingId = 'b${d.startHour}'
      ..holdExpiresAt = DateTime.now().add(const Duration(minutes: 10));
  }

  @override
  Future<void> releaseHold(String bookingId) async {
    await releaseGate?.future;
    held.clear();
  }

  @override
  dynamic noSuchMethod(Invocation i) => super.noSuchMethod(i);
}

Future<BookingFlowViewModel> _flow(_Repo repo) async {
  final f = BookingFlowViewModel(
    repo: repo,
    pricing: Pricing.fallback,
    courts: _courts,
    court: _courts.first,
    date: DateTime.now().add(const Duration(days: 1)),
  );
  await Future<void>.delayed(Duration.zero);
  return f;
}

void main() {
  test('tap a start, then the next hours add up to a total', () async {
    final f = await _flow(_Repo());
    f.tapHour(9);
    expect((f.startHour, f.hours), (9, 1));
    f.tapHour(10);
    f.tapHour(11);
    expect((f.startHour, f.hours), (9, 3));
  });

  test('a 4th hour is refused with the 3-hour rule', () async {
    final f = await _flow(_Repo());
    f.tapHour(9);
    f.tapHour(11); // fills 10 too
    expect(f.hours, 3);
    expect(f.tapHour(12), 'You can book up to 3 hours at a time.');
    expect((f.startHour, f.hours), (9, 3));
  });

  test('tapping the last hour removes it; tapping a lone hour clears', () async {
    final f = await _flow(_Repo());
    f.tapHour(9);
    f.tapHour(10);
    f.tapHour(10);
    expect((f.startHour, f.hours), (9, 1));
    f.tapHour(9);
    expect(f.startHour, isNull);
  });

  test('a booked hour in between starts a new pick instead', () async {
    final f = await _flow(_Repo());
    f.tapHour(18);
    f.tapHour(20); // 7 PM is booked
    expect((f.startHour, f.hours), (20, 1));
    f.tapHour(19); // booked: ignored
    expect((f.startHour, f.hours), (20, 1));
  });

  test('back from step 2 then Continue again on the same hours works', () async {
    final repo = _Repo();
    final f = await _flow(repo);
    f.tapHour(6);
    f.tapHour(8);
    expect(await f.holdSlot(), isTrue);
    // Back pressed: the release is still on its way to the server...
    repo.releaseGate = Completer<void>();
    unawaited(f.releaseHold());
    final again = f.holdSlot();
    repo.releaseGate!.complete();
    expect(await again, isTrue, reason: f.error);
  });
}
