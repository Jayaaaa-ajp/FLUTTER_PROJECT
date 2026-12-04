/// Tap-to-pick hours, shared by player booking and admin walk-ins.
///
/// The first tap picks a 1-hour booking. Tapping the hour right after (or
/// before), or one a little further with only free hours in between, adds
/// hours up to [maxHours]. Tapping the last (or first) picked hour removes
/// it; tapping a lone picked hour clears the pick. A tap that can't join the
/// pick starts a new one there.
class HourPick {
  const HourPick(this.start, this.hours);
  final int? start;
  final int hours;

  static const empty = HourPick(null, 1);

  bool get isEmpty => start == null;
  bool contains(int h) => start != null && h >= start! && h < start! + hours;

  /// Result of tapping [h]. [error] is set (and the pick unchanged) when the
  /// tap would go over [maxHours].
  ({HourPick pick, String? error}) tap(int h, {required bool Function(int hour) isFree, required int maxHours}) {
    final s = start;
    if (s == null) {
      return (pick: isFree(h) ? HourPick(h, 1) : this, error: null);
    }
    final end = s + hours; // exclusive
    if (h >= s && h < end) {
      if (hours == 1) return (pick: empty, error: null);
      if (h == end - 1) return (pick: HourPick(s, hours - 1), error: null);
      if (h == s) return (pick: HourPick(s + 1, hours - 1), error: null);
      return (pick: HourPick(s, h - s + 1), error: null);
    }
    if (!isFree(h)) return (pick: this, error: null);
    final newStart = h < s ? h : s;
    final newEnd = h < s ? end : h + 1;
    final len = newEnd - newStart;
    final gapFree = [for (var x = newStart; x < newEnd; x++) x].every(isFree);
    if (gapFree && len > maxHours) {
      return (pick: this, error: 'You can book up to $maxHours hours at a time.');
    }
    return (pick: gapFree ? HourPick(newStart, len) : HourPick(h, 1), error: null);
  }
}
