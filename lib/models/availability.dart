import 'pricing.dart';

/// What a start time looks like in the time picker.
enum SlotState {
  open,
  booked,
  closed,
  nextHourTaken,
  tooLate,
  past;

  String get label => switch (this) {
        SlotState.open => 'Open',
        SlotState.booked => 'Booked',
        SlotState.closed => 'Closed',
        SlotState.nextHourTaken => 'Next hour taken',
        SlotState.tooLate => 'Too late',
        SlotState.past => 'Passed',
      };
}

class Slot {
  final int hour;
  final SlotState state;

  /// Total court price for the chosen length when [state] is open.
  final int price;

  const Slot(this.hour, this.state, this.price);

  bool get isOpen => state == SlotState.open;
}

/// A locked hour as the server reports it.
class LockedHour {
  final String courtId;
  final int hour;
  final String status;
  final DateTime holdExpiresAt;

  const LockedHour({
    required this.courtId,
    required this.hour,
    required this.status,
    required this.holdExpiresAt,
  });

  /// Paid hours always count. A hold counts only until its 10 minutes run out.
  bool isActive(DateTime now) =>
      status == 'paid' ||
      status == 'checked_in' ||
      (status == 'holding' && holdExpiresAt.isAfter(now));
}

class BlockedSlot {
  final String courtId;
  final int hour;
  final String reason;
  const BlockedSlot(this.courtId, this.hour, this.reason);
}

/// Everything locked or closed on one date, for both courts.
///
/// Fair booking rule from the proposal: a start time is open only when
/// *every* hour it covers is free, so bookings can never overlap.
class DayAvailability {
  final DateTime date;
  final List<LockedHour> locked;
  final List<BlockedSlot> blocked;

  const DayAvailability({
    required this.date,
    required this.locked,
    required this.blocked,
  });

  bool _isLocked(String courtId, int hour, DateTime now) => locked.any(
      (l) => l.courtId == courtId && l.hour == hour && l.isActive(now));

  bool _isBlocked(String courtId, int hour) =>
      blocked.any((b) => b.courtId == courtId && b.hour == hour);

  bool _isPast(int hour, DateTime now) {
    final start = DateTime(date.year, date.month, date.day, hour);
    return !start.isAfter(now);
  }

  /// One entry per start time for [courtId] and a booking of [hours].
  List<Slot> slotsFor({
    required String courtId,
    required int hours,
    required Pricing pricing,
    DateTime? now,
  }) {
    final at = now ?? DateTime.now();
    return [
      for (final h in pricing.openHours)
        Slot(h, _stateFor(courtId, h, hours, pricing, at),
            pricing.courtTotal(h, hours)),
    ];
  }

  SlotState _stateFor(
      String courtId, int start, int hours, Pricing pricing, DateTime now) {
    if (_isPast(start, now)) return SlotState.past;
    if (_isLocked(courtId, start, now)) return SlotState.booked;
    if (_isBlocked(courtId, start)) return SlotState.closed;
    if (start + hours > pricing.closeHour) return SlotState.tooLate;
    for (var h = start + 1; h < start + hours; h++) {
      if (_isLocked(courtId, h, now) || _isBlocked(courtId, h)) {
        return SlotState.nextHourTaken;
      }
    }
    return SlotState.open;
  }

  /// Single hours still bookable on [courtId] (used on Home and Book).
  List<int> openHours(String courtId, Pricing pricing, {DateTime? now}) {
    final at = now ?? DateTime.now();
    return [
      for (final h in pricing.openHours)
        if (!_isPast(h, at) && !_isLocked(courtId, h, at) && !_isBlocked(courtId, h))
          h,
    ];
  }

  /// Hours that have not started yet, for the "x of y left" count.
  int remainingHours(Pricing pricing, {DateTime? now}) {
    final at = now ?? DateTime.now();
    return pricing.openHours.where((h) => !_isPast(h, at)).length;
  }
}
