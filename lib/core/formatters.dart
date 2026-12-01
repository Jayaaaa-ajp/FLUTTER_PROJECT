import 'package:intl/intl.dart';

final _peso0 = NumberFormat.currency(locale: 'en_PH', symbol: '₱', decimalDigits: 0);
final _peso2 = NumberFormat.currency(locale: 'en_PH', symbol: '₱', decimalDigits: 2);

/// ₱1,000
String peso(int amount) => _peso0.format(amount);

/// ₱1,000.00
String pesoExact(int amount) => _peso2.format(amount);

/// 6 AM, 12 PM, 5 PM
String hourLabel(int hour) {
  final h = hour % 24;
  final twelve = h % 12 == 0 ? 12 : h % 12;
  return '$twelve ${h < 12 ? 'AM' : 'PM'}';
}

/// 6a, 12p — for compact grids
String hourShort(int hour) {
  final h = hour % 24;
  final twelve = h % 12 == 0 ? 12 : h % 12;
  return '$twelve${h < 12 ? 'a' : 'p'}';
}

/// 6:00–8:00 PM, or 11:00 AM–1:00 PM when it crosses noon.
String timeRange(int startHour, int hours) {
  final end = startHour + hours;
  String clock(int h) => '${h % 12 == 0 ? 12 : h % 12}:00';
  String ampm(int h) => (h % 24) < 12 ? 'AM' : 'PM';
  if (ampm(startHour) == ampm(end)) {
    return '${clock(startHour)}–${clock(end)} ${ampm(end)}';
  }
  return '${clock(startHour)} ${ampm(startHour)}–${clock(end)} ${ampm(end)}';
}

String hoursLabel(int hours) => hours == 1 ? '1 hour' : '$hours hours';

/// Thu, Oct 29
String shortDate(DateTime d) => DateFormat('EEE, MMM d').format(d);

/// Thursday, October 29, 2026
String longDate(DateTime d) => DateFormat('EEEE, MMMM d, y').format(d);

/// Oct 27, 9:14 PM
String dateTimeShort(DateTime d) => DateFormat('MMM d, h:mm a').format(d);

String monthAbbr(DateTime d) => DateFormat('MMM').format(d).toUpperCase();

String weekdayAbbr(DateTime d) => DateFormat('EEE').format(d).toUpperCase();

/// 1:48
String countdown(Duration d) {
  if (d.isNegative) return '0:00';
  final m = d.inMinutes;
  final s = d.inSeconds % 60;
  return '$m:${s.toString().padLeft(2, '0')}';
}

DateTime dateOnly(DateTime d) => DateTime(d.year, d.month, d.day);

String greeting(DateTime now) {
  if (now.hour < 12) return 'Good morning';
  if (now.hour < 18) return 'Good afternoon';
  return 'Good evening';
}

String initials(String name) {
  final parts = name.trim().split(RegExp(r'\s+')).where((p) => p.isNotEmpty);
  return parts.take(2).map((p) => p[0].toUpperCase()).join();
}

String firstName(String name) => name.trim().split(RegExp(r'\s+')).first;
