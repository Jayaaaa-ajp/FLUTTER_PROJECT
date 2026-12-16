import '../core/formatters.dart';

/// Where players send their down payment (Settings row, set by the owner).
class PaymentAccounts {
  final String? accountName;
  final String? gcashNumber;
  final String? mayaNumber;
  final String? bankName;
  final String? bankAccount;
  const PaymentAccounts({this.accountName, this.gcashNumber, this.mayaNumber, this.bankName, this.bankAccount});

  static const empty = PaymentAccounts();
}

/// GCash · Bank transfer (InstaPay). Each has the owner's real QR code.
/// (Old bookings paid with Maya still show "Maya" in their labels.)
enum PayMethod {
  gcash('GCash', 'Scan our GCash QR', 'assets/payment/gcash_qr.webp'),
  bank('Bank transfer', 'InstaPay QR · any bank or e-wallet', 'assets/payment/bank_qr.webp');

  const PayMethod(this.label, this.hint, this.qrAsset);
  final String label;
  final String hint;

  /// The owner's QR code image, bundled with the app.
  final String qrAsset;

  String number(PaymentAccounts a) => switch (this) {
        PayMethod.gcash => a.gcashNumber ?? '[GCash number]',
        PayMethod.bank => a.bankAccount ?? '[Account number]',
      };

  String numberLabel(PaymentAccounts a) => switch (this) {
        PayMethod.gcash => 'GCash number',
        PayMethod.bank => '${a.bankName ?? '[Bank name]'} acct no.',
      };
}

class MyReport {
  final String id;
  final String category;
  final String message;

  /// sent | in_review | fixed
  final String status;
  final DateTime createdAt;
  final String? bookingCode;
  const MyReport(this.id, this.category, this.message, this.status, this.createdAt, this.bookingCode);

  String get shortId => 'RPT-${id.replaceAll('-', '').substring(0, 4).toUpperCase()}';

  String get categoryLabel => reportCategoryLabel(category);

  String get statusLabel => switch (status) {
        'in_review' => 'In review',
        'fixed' => 'Fixed',
        _ => 'Sent',
      };

  int get step => switch (status) {
        'in_review' => 2,
        'fixed' => 3,
        _ => 1,
      };

  String get note => switch (status) {
        'in_review' => 'The owner is checking this now.',
        'fixed' => 'Marked fixed by the owner. Thank you for telling us.',
        _ => 'Waiting for the owner to open it.',
      };
}

const reportCategories = ['payment', 'court_condition', 'booking', 'app', 'other'];

String reportCategoryLabel(String c) => switch (c) {
      'payment' => 'Payment',
      'court_condition' => 'Court condition',
      'booking' => 'Booking',
      'app' => 'App not working',
      _ => 'Other',
    };

class OpenPlaySlot {
  final String id;
  final DateTime date;
  final int startHour;
  final int hours;
  final int maxPlayers;
  final String level;
  final int pricePerHead;
  final String courtName;
  final int joined;
  const OpenPlaySlot({
    required this.id,
    required this.date,
    required this.startHour,
    required this.hours,
    required this.maxPlayers,
    required this.level,
    required this.pricePerHead,
    required this.courtName,
    required this.joined,
  });

  int get left => (maxPlayers - joined).clamp(0, maxPlayers);
  bool get full => left == 0;
  String get when => '${shortDate(date).split(',').first} · ${hourLabel(startHour)} – ${hourLabel(startHour + hours)}';
}

class MyOpenPlayJoin {
  final String id;
  final int heads;
  final int amount;
  final DateTime date;
  final int startHour;
  final int hours;
  final String courtName;
  final String status;
  const MyOpenPlayJoin(this.id, this.heads, this.amount, this.date, this.startHour, this.hours, this.courtName, this.status);
}

class QueueSpot {
  final String id;
  final String name;
  final int hours;
  final DateTime arrivedAt;
  const QueueSpot(this.id, this.name, this.hours, this.arrivedAt);

  /// Privacy: first name and last initial only on the public board.
  String get shortName {
    final parts = name.trim().split(RegExp(r'\s+'));
    return parts.length < 2 ? parts.first : '${parts.first} ${parts.last[0]}.';
  }
}
