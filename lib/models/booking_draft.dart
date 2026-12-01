import 'court.dart';
import 'pricing.dart';

/// A booking the player is building in the 3-step flow. Lives only in the
/// app until step 2 holds it on the server.
class BookingDraft {
  final Court court;
  final DateTime date;
  final int startHour;
  final int hours;
  int players;
  int paddles;
  String note;

  /// Set once the slot is held on the server.
  String? bookingId;
  String? code;
  DateTime? holdExpiresAt;

  BookingDraft({
    required this.court,
    required this.date,
    required this.startHour,
    required this.hours,
    this.players = 4,
    this.paddles = 0,
    this.note = '',
  });

  static const maxPlayers = 4;
  static const maxPaddles = 4;

  int courtTotal(Pricing p) => p.courtTotal(startHour, hours);
  int paddleTotal(Pricing p) => paddles * p.paddleFee;
  int total(Pricing p) => courtTotal(p) + paddleTotal(p);

  List<int> get lockedHours => [for (var h = startHour; h < startHour + hours; h++) h];

  /// "2 hrs × ₱400" when one rate applies, otherwise "2 hrs".
  String rateLine(Pricing p) {
    final rates = lockedHours.map(p.rateFor).toSet();
    final hrs = hours == 1 ? '1 hr' : '$hours hrs';
    if (rates.length == 1) {
      return '$hrs × ₱${rates.first}';
    }
    return '$hrs (mixed rates)';
  }
}
