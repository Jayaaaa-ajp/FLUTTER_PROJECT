/// One of the four hourly price time frames (BR-04).
class PriceBand {
  final String label;
  final String name;

  /// First and last start hour in this band (inclusive).
  final int from;
  final int to;
  const PriceBand(this.label, this.name, this.from, this.to);

  bool contains(int hour) => hour >= from && hour <= to;
}

/// Prices and booking rules. One row in the database, used everywhere a price
/// is shown so the owner's changes reach every screen at once.
class Pricing {
  final int rateMorning;
  final int rateMidday;
  final int rateAfternoon;
  final int rateEvening;
  final int openHour;
  final int closeHour;
  final int paddleFee;
  final int holdMinutes;
  final int maxHours;
  final int downPaymentPercent;
  final int openPlayPrice;

  const Pricing({
    required this.rateMorning,
    required this.rateMidday,
    required this.rateAfternoon,
    required this.rateEvening,
    required this.openHour,
    required this.closeHour,
    required this.paddleFee,
    required this.holdMinutes,
    required this.maxHours,
    required this.downPaymentPercent,
    required this.openPlayPrice,
  });

  /// Rates from the Ember Mobile design (to confirm with the owner).
  static const fallback = Pricing(
    rateMorning: 400,
    rateMidday: 350,
    rateAfternoon: 450,
    rateEvening: 500,
    openHour: 6,
    closeHour: 22,
    paddleFee: 80,
    holdMinutes: 10,
    maxHours: 3,
    downPaymentPercent: 50,
    openPlayPrice: 100,
  );

  /// 6–9 AM · 10 AM–1 PM · 2–5 PM · 6 PM onwards
  static const bands = [
    PriceBand('6 AM – 9 AM', 'Morning', 6, 9),
    PriceBand('10 AM – 1 PM', 'Midday', 10, 13),
    PriceBand('2 PM – 5 PM', 'Afternoon', 14, 17),
    PriceBand('6 PM onwards', 'Evening · lights on', 18, 23),
  ];

  static int bandIndex(int hour) => hour < 10
      ? 0
      : hour < 14
          ? 1
          : hour < 18
              ? 2
              : 3;

  List<int> get rates => [rateMorning, rateMidday, rateAfternoon, rateEvening];

  int rateFor(int hour) => rates[bandIndex(hour)];

  /// Evening band: lights on.
  bool isNight(int hour) => bandIndex(hour) == 3;

  int courtTotal(int startHour, int hours) {
    var total = 0;
    for (var h = startHour; h < startHour + hours; h++) {
      total += rateFor(h);
    }
    return total;
  }

  /// BR-05: 50% down payment, rounded up to the peso.
  int downPayment(int total) => (total * downPaymentPercent / 100).ceil();

  int lowestRate() => rates.reduce((a, b) => a < b ? a : b);

  /// Every hour the courts are open, e.g. 6..21 for 6 AM–10 PM.
  List<int> get openHours => [for (var h = openHour; h < closeHour; h++) h];

  Pricing copyWithRates(List<int> r) => Pricing(
        rateMorning: r[0],
        rateMidday: r[1],
        rateAfternoon: r[2],
        rateEvening: r[3],
        openHour: openHour,
        closeHour: closeHour,
        paddleFee: paddleFee,
        holdMinutes: holdMinutes,
        maxHours: maxHours,
        downPaymentPercent: downPaymentPercent,
        openPlayPrice: openPlayPrice,
      );
}
