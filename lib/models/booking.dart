import '../core/formatters.dart';

class Booking {
  final String id;
  final String code;
  final String courtId;
  final String courtName;
  final DateTime date;
  final int startHour;
  final int hours;
  final int players;
  final int paddles;
  final String? note;
  final int courtTotal;
  final int paddleTotal;
  final int total;

  /// holding | paid | checked_in | cancelled | refunded | expired | no_show
  final String status;
  final String? payMethod;

  /// half (50% down) | full
  final String payOption;
  final int amountPaid;
  final String? receiptNo;
  final DateTime? paidAt;
  final bool lateNotice;
  final DateTime? checkedInAt;
  final int rescheduleCount;
  final DateTime? cancelledAt;
  final String? cancelReason;

  /// Paid in the app, but the owner hasn't approved the receipt yet. The
  /// hours are reserved; the QR pass shows once approved.
  final bool awaitingApproval;

  /// Latest refund on this booking: waiting | refunded | declined | not_eligible
  final String? refundStatus;
  final int refundAmount;

  const Booking({
    required this.id,
    required this.code,
    required this.courtId,
    required this.courtName,
    required this.date,
    required this.startHour,
    required this.hours,
    required this.players,
    required this.paddles,
    required this.note,
    required this.courtTotal,
    required this.paddleTotal,
    required this.total,
    required this.status,
    required this.payMethod,
    this.payOption = 'full',
    int? amountPaid,
    required this.receiptNo,
    required this.paidAt,
    this.lateNotice = false,
    this.checkedInAt,
    required this.rescheduleCount,
    required this.cancelledAt,
    this.cancelReason,
    this.awaitingApproval = false,
    this.refundStatus,
    this.refundAmount = 0,
  }) : amountPaid = amountPaid ?? total;

  DateTime get startsAt => DateTime(date.year, date.month, date.day, startHour);
  DateTime get endsAt => startsAt.add(Duration(hours: hours));

  /// BR-08: free cancel or one reschedule up to 24 hours before.
  DateTime get freeChangeDeadline => startsAt.subtract(const Duration(hours: 24));

  bool get isActive => status == 'paid' || status == 'checked_in';
  bool get isUpcoming => isActive && endsAt.isAfter(DateTime.now());
  bool get canCancel => status == 'paid' && startsAt.isAfter(DateTime.now());
  bool get refundable => DateTime.now().isBefore(freeChangeDeadline);
  bool get canReschedule => status == 'paid' && rescheduleCount == 0 && refundable;

  /// BR-11: tell Ember at least 1 hour before the start.
  bool get canSendLateNotice =>
      status == 'paid' && startsAt.difference(DateTime.now()) >= const Duration(hours: 1);

  int get balance => isActive ? (total - amountPaid).clamp(0, total) : 0;

  String get timeText => timeRange(startHour, hours);

  String get statusLabel => switch (status) {
        'paid' => endsAt.isBefore(DateTime.now())
            ? 'Done'
            : awaitingApproval
                ? 'Waiting for approval'
                : balance > 0
                ? '50% paid'
                : 'Paid',
        'checked_in' => 'Checked in',
        'cancelled' => switch (refundStatus) {
            'waiting' => 'Refund pending',
            'refunded' => 'Refunded',
            _ => 'Cancelled',
          },
        'refunded' => 'Refunded',
        'no_show' => 'Auto-cancelled',
        'rejected' => 'Payment rejected',
        'holding' => 'On hold',
        'expired' => 'Expired',
        _ => status,
      };

  String get payMethodLabel => switch (payMethod) {
        'gcash' => 'GCash',
        'maya' => 'Maya',
        'bank' => 'Bank transfer',
        'card' => 'Card',
        'cash' => 'Cash',
        _ => '—',
      };

  bool matches(String query) {
    final q = query.trim().toLowerCase();
    if (q.isEmpty) return true;
    return code.toLowerCase().contains(q) ||
        courtName.toLowerCase().contains(q) ||
        shortDate(date).toLowerCase().contains(q) ||
        longDate(date).toLowerCase().contains(q);
  }
}
