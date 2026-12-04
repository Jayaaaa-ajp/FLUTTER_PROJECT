import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../view_models/bookings_view_model.dart';
import '../../core/ember_tokens.dart';
import '../../core/formatters.dart';
import '../../models/booking.dart';
import '../help/report_problem_view.dart';
import '../widgets/customer_ui.dart';
import '../widgets/ember_ui.dart';
import 'cancel_view.dart';
import 'my_bookings_view.dart';
import 'reschedule_view.dart';

/// Booking pass: QR, details, cost, reschedule rule, "Running late?".
class BookingDetailsView extends StatelessWidget {
  const BookingDetailsView({super.key, required this.bookingId});
  final String bookingId;

  void _menu(BuildContext context, Booking b) {
    showEmberSheet<void>(context, (ctx) {
      void go(Widget v) {
        Navigator.of(ctx).pop();
        Navigator.of(context).push(MaterialPageRoute(builder: (_) => v));
      }

      return Column(mainAxisSize: MainAxisSize.min, children: [
        MenuRow(
          icon: Icons.event_repeat,
          label: b.canReschedule ? 'Reschedule' : 'Reschedule (not available)',
          onTap: b.canReschedule
              ? () => go(RescheduleView(booking: b))
              : () {
                  Navigator.of(ctx).pop();
                  toast(context, b.rescheduleCount > 0
                      ? 'You already moved this booking once.'
                      : 'You can only reschedule up to 24 hours before your game.');
                },
        ),
        MenuRow(icon: Icons.support_agent, label: 'Get help', onTap: () => go(ReportProblemView(category: 'booking', bookingId: b.id))),
        if (b.canCancel) MenuRow(icon: Icons.cancel_outlined, label: 'Cancel booking', last: true, onTap: () => go(CancelView(booking: b))),
      ]);
    });
  }

  Future<void> _late(BuildContext context, Booking b) async {
    final c = context.read<BookingsViewModel>();
    final err = await c.setLateNotice(b, !b.lateNotice);
    if (!context.mounted) return;
    toast(context, err ?? (b.lateNotice ? 'Late notice removed.' : 'Pickleball App knows you\'re running late. Your court is kept for you.'));
  }

  @override
  Widget build(BuildContext context) {
    final c = context.watch<BookingsViewModel>();
    final b = c.byId(bookingId);
    final t = context.ember;
    if (b == null) {
      return const EPage(
        title: 'Booking',
        body: EmptyBlock(icon: Icons.search_off, title: 'Booking not found', message: 'It may have been removed. Pull to refresh My bookings.'),
      );
    }
    final upcoming = b.isUpcoming;

    return EPage(
      title: 'Booking details',
      trailing: upcoming
          ? IconButton(tooltip: 'More', onPressed: () => _menu(context, b), icon: Icon(Icons.more_horiz, color: t.text))
          : null,
      body: RefreshIndicator(
        color: t.accent,
        onRefresh: c.load,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
          children: [
            ECard(
              radius: 20,
              padding: EdgeInsets.zero,
              builder: (s) => Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                if (b.isActive && b.awaitingApproval)
                  PendingApprovalCard(code: b.code)
                else if (b.isActive)
                  QrPass(code: b.code),
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Row(children: [
                      Expanded(child: Text(b.courtName, style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: s.text))),
                      StatusChip(booking: b),
                    ]),
                    if (!b.isActive) ...[
                      const SizedBox(height: 4),
                      Text(b.code, style: TextStyle(fontSize: 14, letterSpacing: 1.2, color: s.muted)),
                    ],
                    const SizedBox(height: 16),
                    IconLine(Icons.calendar_today_outlined, longDate(b.date)),
                    const SizedBox(height: 12),
                    IconLine(Icons.schedule, '${b.timeText} · ${hoursLabel(b.hours)}'),
                    const SizedBox(height: 12),
                    IconLine(Icons.groups_outlined, '${b.players} players · ${b.paddles == 0 ? 'no rentals' : '${b.paddles} paddles'}'),
                    if (b.note != null && b.note!.isNotEmpty) ...[
                      const SizedBox(height: 12),
                      IconLine(Icons.sticky_note_2_outlined, b.note!),
                    ],
                  ]),
                ),
              ]),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(borderRadius: BorderRadius.circular(16), border: Border.all(color: t.border)),
              child: Column(children: [
                _Line('Court', pesoExact(b.courtTotal)),
                if (b.paddleTotal > 0) ...[const SizedBox(height: 8), _Line('Paddles', pesoExact(b.paddleTotal))],
                Divider(height: 24, color: t.border),
                _Line('Total', pesoExact(b.total), bold: true),
                const SizedBox(height: 8),
                _Line('Paid · ${b.payMethodLabel}', pesoExact(b.amountPaid)),
                if (b.balance > 0) ...[
                  const SizedBox(height: 8),
                  _Line('Balance · pay before your game', pesoExact(b.balance), accent: true),
                ],
                if (b.refundStatus != null) ...[
                  const SizedBox(height: 8),
                  _Line(b.refundStatus == 'refunded' ? 'Refunded' : 'Refund pending (5–7 banking days)', pesoExact(b.refundAmount), accent: true),
                ],
              ]),
            ),
            if (upcoming && b.status == 'paid') ...[
              const SizedBox(height: 16),
              NoteLine(
                b.rescheduleCount > 0
                    ? 'You already moved this booking once. Free cancel until ${dateTimeShort(b.freeChangeDeadline)}.'
                    : b.refundable
                        ? 'Free cancel or one reschedule until ${dateTimeShort(b.freeChangeDeadline)}.'
                        : 'Less than 24 hours to go, so this booking can\'t be cancelled or moved for a refund.',
              ),
              const SizedBox(height: 16),
              _LateCard(booking: b, onTap: () => _late(context, b)),
            ],
            if (b.status == 'rejected') ...[
              const SizedBox(height: 16),
              NoteLine(
                'Pickleball App could not approve this payment${b.cancelReason != null ? ': ${b.cancelReason}' : ''}. '
                'The time was released. If you already sent money, use Get help so the owner can sort it out.',
                icon: Icons.error_outline,
              ),
            ],
            if (b.status == 'checked_in') ...[
              const SizedBox(height: 16),
              const NoteLine('You\'re checked in. Enjoy your game!', icon: Icons.check_circle_outline),
            ],
          ],
        ),
      ),
    );
  }
}

class _LateCard extends StatelessWidget {
  const _LateCard({required this.booking, required this.onTap});
  final Booking booking;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final warn = lateColor(context);
    final b = booking;
    final can = b.canSendLateNotice || b.lateNotice;
    return ECard(
      borderColor: (s) => b.lateNotice ? warn : s.border,
      builder: (s) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Icon(Icons.directions_run, color: warn),
          const SizedBox(width: 10),
          Text('Running late?', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: s.text)),
        ]),
        const SizedBox(height: 6),
        Text(
          b.lateNotice
              ? 'Pickleball App knows you\'re running late. We\'ll keep your court for the first 15 minutes. Your game still ends on time.'
              : can
                  ? 'Tell Pickleball App at least 1 hour before. We keep your court for 15 minutes, then it may go to walk-ins.'
                  : 'Late notices close 1 hour before your game. Call the front desk if you\'re on your way.',
          style: TextStyle(fontSize: 13, height: 1.45, color: s.muted),
        ),
        const SizedBox(height: 12),
        SizedBox(
          width: double.infinity,
          height: 46,
          child: OutlinedButton.icon(
            onPressed: can ? onTap : null,
            icon: Icon(b.lateNotice ? Icons.undo : Icons.schedule_send, size: 18),
            label: Text(b.lateNotice ? 'I\'m on time after all' : 'I\'ll be late', style: const TextStyle(fontWeight: FontWeight.w600)),
            style: OutlinedButton.styleFrom(
              foregroundColor: warn,
              side: BorderSide(color: can ? warn : s.border),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
          ),
        ),
      ]),
    );
  }
}

class _Line extends StatelessWidget {
  const _Line(this.label, this.value, {this.bold = false, this.accent = false});
  final String label;
  final String value;
  final bool bold;
  final bool accent;
  @override
  Widget build(BuildContext context) {
    final t = context.ember;
    final c = accent ? t.accent : t.text;
    return Row(children: [
      Expanded(child: Text(label, style: TextStyle(fontSize: 14, color: bold || accent ? c : t.muted, fontWeight: bold ? FontWeight.w700 : null))),
      Text(value, style: TextStyle(fontSize: bold ? 17 : 14, fontWeight: bold || accent ? FontWeight.w700 : FontWeight.w500, color: c)),
    ]);
  }
}
