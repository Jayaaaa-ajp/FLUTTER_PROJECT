import '../core/formatters.dart';
import 'pricing.dart';

/// Owner-side payment state for a booking (Payment status on the design).
enum PayState {
  /// Fully paid: total received.
  paid,

  /// Only the 50% down payment is in; collect the rest at the desk (BR-07).
  pending,
  cancelled;

  String get label => switch (this) {
        PayState.paid => 'Fully paid',
        PayState.pending => 'Pending · 50%',
        PayState.cancelled => 'Cancelled',
      };
}

/// A booking as the owner sees it on the schedule and dashboard.
class AdminSlotBooking {
  final String id;
  final String code;
  final String courtId;
  final int startHour;
  final int hours;
  final int players;
  final int paddles;
  final int total;
  final int amountPaid;
  final String payOption;
  final String? payMethod;

  /// holding | paid | checked_in
  final String status;
  final DateTime holdExpiresAt;
  final String source;
  final String? userId;
  final String playerName;
  final String? phone;
  final String? receiptUrl;
  final DateTime? receiptCheckedAt;
  final bool lateNotice;

  const AdminSlotBooking({
    required this.id,
    required this.code,
    required this.courtId,
    required this.startHour,
    required this.hours,
    required this.players,
    required this.paddles,
    required this.total,
    required this.amountPaid,
    required this.payOption,
    required this.payMethod,
    required this.status,
    required this.holdExpiresAt,
    required this.source,
    required this.userId,
    required this.playerName,
    required this.phone,
    required this.receiptUrl,
    required this.receiptCheckedAt,
    required this.lateNotice,
  });

  bool covers(int hour) => hour >= startHour && hour < startHour + hours;
  bool get isHolding => status == 'holding';
  bool get isWalkIn => source == 'walk_in';
  bool get isCheckedIn => status == 'checked_in';
  bool isLive(DateTime now) => !isHolding || holdExpiresAt.isAfter(now);
  int get balance => (total - amountPaid).clamp(0, total);
  bool get hasBalance => !isHolding && balance > 0;
  bool get receiptToCheck => receiptUrl != null && receiptCheckedAt == null;
}

class AdminBlocked {
  final String id;
  final String courtId;
  final int hour;
  final String reason;
  final String? openPlayId;
  const AdminBlocked(this.id, this.courtId, this.hour, this.reason, {this.openPlayId});

  bool get isOpenPlay => openPlayId != null || reason == 'open_play';
  String get reasonLabel => blockReasonLabel(reason);
}

String blockReasonLabel(String r) => switch (r) {
      'maintenance' => 'Maintenance',
      'private_event' => 'Private event',
      'bad_weather' => 'Bad weather',
      'holiday' => 'Holiday',
      'open_play' => 'Open play',
      _ => r,
    };

class QueuedPlayer {
  final String id;
  final String name;
  final String? phone;
  final int hours;
  final DateTime arrivedAt;
  const QueuedPlayer(this.id, this.name, this.phone, this.hours, this.arrivedAt);
}

/// Where a queued player would play: earliest free time that fits.
class QueuePlan {
  final String courtId;
  final int startHour;
  final int hours;
  const QueuePlan(this.courtId, this.startHour, this.hours);
}

enum CellKind { open, booked, holding, queued, closed, past }

/// One square in the schedule table.
class ScheduleCell {
  final CellKind kind;
  final int hour;
  final AdminSlotBooking? booking;
  final AdminBlocked? blocked;
  final QueuedPlayer? queued;
  final int price;
  final bool past;
  const ScheduleCell(this.kind, this.hour,
      {this.booking, this.blocked, this.queued, this.price = 0, this.past = false});
}

/// Both courts for one date.
class AdminDaySchedule {
  final DateTime date;
  final List<AdminSlotBooking> bookings;
  final List<AdminBlocked> blocked;
  final List<QueuedPlayer> queue;

  const AdminDaySchedule({
    required this.date,
    required this.bookings,
    required this.blocked,
    this.queue = const [],
  });

  bool get isToday => date == dateOnly(DateTime.now());

  AdminSlotBooking? bookingAt(String courtId, int hour, DateTime now) {
    for (final b in bookings) {
      if (b.courtId == courtId && b.covers(hour) && b.isLive(now)) return b;
    }
    return null;
  }

  AdminBlocked? blockedAt(String courtId, int hour) {
    for (final x in blocked) {
      if (x.courtId == courtId && x.hour == hour) return x;
    }
    return null;
  }

  bool _hourPast(int hour, DateTime now) => !DateTime(date.year, date.month, date.day, hour).isAfter(now);

  /// Free for a new booking: not booked, held, closed or already started.
  bool isFree(String courtId, int hour, {DateTime? now}) {
    final at = now ?? DateTime.now();
    return !_hourPast(hour, at) && bookingAt(courtId, hour, at) == null && blockedAt(courtId, hour) == null;
  }

  /// First come, first served: in arrival order, each queued player gets the
  /// earliest free time on either court that fits their hours.
  Map<String, QueuePlan?> queuePlans(List<String> courtIds, Pricing p, {DateTime? now}) {
    final at = now ?? DateTime.now();
    final taken = <String>{};
    final out = <String, QueuePlan?>{};
    for (final q in queue) {
      QueuePlan? plan;
      for (var h = p.openHour; plan == null && h + q.hours <= p.closeHour; h++) {
        for (final c in courtIds) {
          final fits = [for (var i = 0; i < q.hours; i++) h + i]
              .every((x) => isFree(c, x, now: at) && !taken.contains('$c-$x'));
          if (fits) {
            for (var i = 0; i < q.hours; i++) {
              taken.add('$c-${h + i}');
            }
            plan = QueuePlan(c, h, q.hours);
            break;
          }
        }
      }
      out[q.id] = plan;
    }
    return out;
  }

  ScheduleCell cell(String courtId, int hour, int price,
      {DateTime? now, Map<String, QueuePlan?> plans = const {}}) {
    final at = now ?? DateTime.now();
    final past = _hourPast(hour, at);
    final b = bookingAt(courtId, hour, at);
    if (b != null) {
      return ScheduleCell(b.isHolding ? CellKind.holding : CellKind.booked, hour, booking: b, past: past);
    }
    final x = blockedAt(courtId, hour);
    if (x != null) return ScheduleCell(CellKind.closed, hour, blocked: x, past: past);
    if (past) return ScheduleCell(CellKind.past, hour, price: price, past: true);
    for (final q in queue) {
      final plan = plans[q.id];
      if (plan != null && plan.courtId == courtId && hour >= plan.startHour && hour < plan.startHour + plan.hours) {
        return ScheduleCell(CellKind.queued, hour, queued: q, price: price);
      }
    }
    return ScheduleCell(CellKind.open, hour, price: price);
  }

  List<AdminSlotBooking> get paid =>
      bookings.where((b) => b.status == 'paid' || b.status == 'checked_in').toList();

  /// Court revenue for the day (full booking value).
  int get revenue => paid.fold(0, (s, b) => s + b.total);
  int get hoursBooked => paid.fold(0, (s, b) => s + b.hours);
  int hoursFor(String courtId) => paid.where((b) => b.courtId == courtId).fold(0, (s, b) => s + b.hours);
  int get distinctPlayers => paid.where((b) => b.userId != null).map((b) => b.userId).toSet().length;
  List<AdminSlotBooking> get balancesDue => paid.where((b) => b.hasBalance).toList();
  List<AdminSlotBooking> get walkIns => paid.where((b) => b.isWalkIn).toList();
}

/// Row in the owner's Bookings list.
class AdminBookingRow {
  final String id;
  final String code;
  final DateTime date;
  final int startHour;
  final int hours;
  final int total;
  final int amountPaid;
  final String status;
  final String source;
  final String courtName;
  final String playerName;
  final bool receiptToCheck;

  const AdminBookingRow({
    required this.id,
    required this.code,
    required this.date,
    required this.startHour,
    required this.hours,
    required this.total,
    required this.amountPaid,
    required this.status,
    required this.source,
    required this.courtName,
    required this.playerName,
    required this.receiptToCheck,
  });

  DateTime get endsAt => DateTime(date.year, date.month, date.day, startHour + hours);
  bool get pendingBalance => (status == 'paid' || status == 'checked_in') && amountPaid < total;

  String get statusLabel => switch (status) {
        'paid' => endsAt.isBefore(DateTime.now())
            ? 'Done'
            : pendingBalance
                ? 'Pending · 50%'
                : 'Paid',
        'checked_in' => 'Checked in',
        'cancelled' => 'Cancelled',
        'refunded' => 'Refunded',
        'no_show' => 'No-show',
        'rejected' => 'Payment rejected',
        _ => status,
      };

  bool matches(String q) {
    final s = q.trim().toLowerCase();
    if (s.isEmpty) return true;
    return playerName.toLowerCase().contains(s) ||
        code.toLowerCase().contains(s) ||
        courtName.toLowerCase().contains(s);
  }
}

class AdminBookingDetail {
  final String id;
  final String code;
  final DateTime date;
  final int startHour;
  final int hours;
  final int players;
  final int paddles;
  final String? note;
  final int courtTotal;
  final int paddleTotal;
  final int total;
  final int amountPaid;
  final String payOption;
  final String status;
  final String? payMethod;
  final String? receiptNo;
  final String? receiptUrl;
  final DateTime? receiptCheckedAt;
  final DateTime? balancePaidAt;
  final bool lateNotice;
  final DateTime? paidAt;
  final DateTime? cancelledAt;
  final String? cancelReason;
  final DateTime? checkedInAt;
  final String source;
  final String courtName;
  final String? userId;
  final String playerName;
  final String? phone;
  final String? email;

  const AdminBookingDetail({
    required this.id,
    required this.code,
    required this.date,
    required this.startHour,
    required this.hours,
    required this.players,
    required this.paddles,
    required this.note,
    required this.courtTotal,
    required this.paddleTotal,
    required this.total,
    required this.amountPaid,
    required this.payOption,
    required this.status,
    required this.payMethod,
    required this.receiptNo,
    required this.receiptUrl,
    required this.receiptCheckedAt,
    required this.balancePaidAt,
    required this.lateNotice,
    required this.paidAt,
    required this.cancelledAt,
    required this.cancelReason,
    required this.checkedInAt,
    required this.source,
    required this.courtName,
    required this.userId,
    required this.playerName,
    required this.phone,
    required this.email,
  });

  DateTime get startsAt => DateTime(date.year, date.month, date.day, startHour);
  bool get isWalkIn => source == 'walk_in';
  bool get isActive => status == 'paid' || status == 'checked_in';
  bool get isCheckedIn => status == 'checked_in';

  /// Paid in the app; the owner still has to approve the receipt.
  bool get receiptToCheck => receiptUrl != null && receiptCheckedAt == null;

  PayState get payState => !isActive
      ? PayState.cancelled
      : amountPaid >= total
          ? PayState.paid
          : PayState.pending;

  int get downPayment => payOption == 'half' ? (total / 2).ceil() : total;
  int get balance => (total - amountPaid).clamp(0, total);

  /// BR-11: auto-cancel allowed once 30 minutes have passed without check-in.
  DateTime get lateDeadline => startsAt.add(const Duration(minutes: 30));
  bool canNoShow(DateTime now) =>
      status == 'paid' && !lateNotice && !isWalkIn && userId != null && !now.isBefore(lateDeadline);

  String get maskedPhone {
    final digits = (phone ?? '').replaceAll(RegExp(r'\D'), '');
    if (digits.length < 7) return phone ?? '';
    return '+${digits.substring(0, 2)} ${digits.substring(2, 5)} ••• ${digits.substring(digits.length - 4)}';
  }

  String get statusChip => switch (status) {
        'no_show' => 'Auto-cancelled · late',
        'rejected' => 'Payment rejected',
        'refunded' => 'Refunded',
        'cancelled' => 'Cancelled',
        'checked_in' => 'Checked in · ${payState == PayState.paid ? 'Paid' : 'Pending'}',
        _ => lateNotice ? '${payState.label} · Late notice' : payState.label,
      };

  String get payMethodLabel => switch (payMethod) {
        'gcash' => 'GCash',
        'maya' => 'Maya',
        'bank' => 'Bank transfer',
        'card' => 'Card',
        'cash' => 'Cash',
        _ => '—',
      };
}

class RefundRequest {
  final String id;
  final int amount;
  final String reason;

  /// waiting | refunded | declined
  final String status;
  final DateTime createdAt;
  final String userId;
  final String playerName;
  final String? bookingId;
  final String code;
  final String courtName;
  final DateTime date;
  final int startHour;
  final int hours;
  final DateTime? cancelledAt;
  final bool openPlay;

  const RefundRequest({
    required this.id,
    required this.amount,
    required this.reason,
    required this.status,
    required this.createdAt,
    required this.userId,
    required this.playerName,
    required this.bookingId,
    required this.code,
    required this.courtName,
    required this.date,
    required this.startHour,
    required this.hours,
    required this.cancelledAt,
    required this.openPlay,
  });

  DateTime get startsAt => DateTime(date.year, date.month, date.day, startHour);
  Duration get noticeGiven => startsAt.difference(cancelledAt ?? createdAt);
  bool get policyAllowsRefund => noticeGiven >= const Duration(hours: 24);

  String get noticeText {
    final d = noticeGiven;
    if (d.inDays >= 1) return '${d.inDays} day${d.inDays == 1 ? '' : 's'} before';
    if (d.inHours >= 1) return '${d.inHours} hr${d.inHours == 1 ? '' : 's'} before';
    return 'less than an hour before';
  }

  String get summary => '$code · $courtName · ${shortDate(date)} · ${timeRange(startHour, hours)}';
}

class PlayerReport {
  final String id;
  final String category;
  final String message;

  /// sent | in_review | fixed
  final String status;
  final DateTime createdAt;
  final String userId;
  final String playerName;
  final String? bookingCode;
  final String? courtId;

  const PlayerReport({
    required this.id,
    required this.category,
    required this.message,
    required this.status,
    required this.createdAt,
    required this.userId,
    required this.playerName,
    required this.bookingCode,
    required this.courtId,
  });

  String get categoryLabel => switch (category) {
        'payment' => 'Payment',
        'court_condition' => 'Court condition',
        'booking' => 'Booking',
        'app' => 'App not working',
        _ => 'Other',
      };

  String get shortId => 'RPT-${id.replaceAll('-', '').substring(0, 4).toUpperCase()}';
}

class ClosedHour {
  final String id;
  final DateTime date;
  final int hour;
  final String reason;
  final String courtId;
  final String courtName;
  final bool openPlay;
  const ClosedHour(this.id, this.date, this.hour, this.reason, this.courtId, this.courtName, this.openPlay);
}

class OpenPlayJoin {
  final String name;
  final int heads;
  final int amount;
  const OpenPlayJoin(this.name, this.heads, this.amount);
}

class OpenPlaySession {
  final String id;
  final DateTime date;
  final int startHour;
  final int hours;
  final int maxPlayers;
  final String level;
  final int pricePerHead;
  final String courtId;
  final String courtName;
  final List<OpenPlayJoin> joins;

  const OpenPlaySession({
    required this.id,
    required this.date,
    required this.startHour,
    required this.hours,
    required this.maxPlayers,
    required this.level,
    required this.pricePerHead,
    required this.courtId,
    required this.courtName,
    required this.joins,
  });

  int get heads => joins.fold(0, (s, j) => s + j.heads);
  int get revenue => joins.fold(0, (s, j) => s + j.amount);
}

class LiveAnnouncement {
  final String id;
  final String title;
  final String message;
  final String audience;
  final DateTime createdAt;
  const LiveAnnouncement(this.id, this.title, this.message, this.audience, this.createdAt);
}

/// One paid booking row for the summary report.
class SummaryRow {
  final DateTime date;
  final int startHour;
  final int hours;
  final int total;
  final String courtId;
  final String? playerKey;
  final String playerName;
  const SummaryRow(this.date, this.startHour, this.hours, this.total, this.courtId, this.playerKey, this.playerName);
}

class SummaryData {
  final DateTime from;
  final DateTime to;
  final List<SummaryRow> rows;

  /// Open play head count and money by date + court.
  final List<({DateTime date, String courtId, int heads, int amount})> openPlay;
  const SummaryData({required this.from, required this.to, required this.rows, required this.openPlay});
}
