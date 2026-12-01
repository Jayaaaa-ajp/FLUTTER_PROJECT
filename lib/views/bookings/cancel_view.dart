import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../view_models/bookings_view_model.dart';
import '../../core/ember_tokens.dart';
import '../../core/formatters.dart';
import '../../models/booking.dart';
import '../widgets/customer_ui.dart';
import '../widgets/ember_ui.dart';

/// Cancel with a reason. BR-08: refund only up to 24 hours before.
class CancelView extends StatefulWidget {
  const CancelView({super.key, required this.booking});
  final Booking booking;
  @override
  State<CancelView> createState() => _CancelViewState();
}

class _CancelViewState extends State<CancelView> {
  static const _reasons = ['Schedule changed', 'Bad weather', 'Not enough players', 'Booked by mistake', 'Other'];
  String? _reason;
  final _other = TextEditingController();
  bool _busy = false;

  @override
  void dispose() {
    _other.dispose();
    super.dispose();
  }

  Future<void> _cancel() async {
    final b = widget.booking;
    final reason = _reason == 'Other' && _other.text.trim().isNotEmpty ? 'Other: ${_other.text.trim()}' : _reason!;
    setState(() => _busy = true);
    final err = await context.read<BookingsViewModel>().cancel(b, reason);
    if (!mounted) return;
    setState(() => _busy = false);
    if (err != null) {
      toast(context, err);
      return;
    }
    final nav = Navigator.of(context);
    nav.pushReplacement(MaterialPageRoute(
      builder: (ctx) => ResultScreen(
        icon: Icons.event_busy,
        filled: false,
        title: 'Booking cancelled',
        message: b.refundable
            ? '${pesoExact(b.amountPaid)} goes back to the same ${b.payMethodLabel} account within 5–7 banking days. The hours are open to others again.'
            : 'Your booking is cancelled. It was within 24 hours, so there\'s no refund.',
        primary: 'Back to My bookings',
        onPrimary: () => Navigator.of(ctx)
          ..pop()
          ..pop(),
      ),
    ));
  }

  @override
  Widget build(BuildContext context) {
    final b = widget.booking;
    final t = context.ember;
    return EPage(
      title: 'Cancel booking',
      body: ListView(padding: const EdgeInsets.fromLTRB(24, 8, 24, 24), children: [
        ECard(
          builder: (s) => Row(children: [
            const CourtArt(height: 56, mini: true),
            const SizedBox(width: 14),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(b.courtName, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: s.text)),
                const SizedBox(height: 2),
                Text('${shortDate(b.date)} · ${b.timeText}', style: TextStyle(fontSize: 14, color: s.muted)),
              ]),
            ),
          ]),
        ),
        const SizedBox(height: 16),
        ECard(
          color: (s) => b.refundable ? s.okSoft : s.dangerSoft,
          borderColor: (s) => Colors.transparent,
          builder: (s) => Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Icon(b.refundable ? Icons.check_circle_outline : Icons.error_outline, color: b.refundable ? s.ok : s.danger),
            const SizedBox(width: 12),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(b.refundable ? 'You get ${pesoExact(b.amountPaid)} back' : 'No refund',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: s.text)),
                const SizedBox(height: 4),
                Text(
                  b.refundable
                      ? 'Refunded to the same ${b.payMethodLabel} account within 5–7 banking days.'
                      : 'Your game starts in less than 24 hours, so the payment can\'t be refunded.',
                  style: TextStyle(fontSize: 13, height: 1.45, color: s.text2),
                ),
              ]),
            ),
          ]),
        ),
        const SizedBox(height: 24),
        const H2('Why are you cancelling?', size: 16),
        const SizedBox(height: 8),
        for (final r in _reasons)
          InkWell(
            onTap: () => setState(() => _reason = r),
            borderRadius: BorderRadius.circular(10),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: Row(children: [
                Icon(_reason == r ? Icons.radio_button_checked : Icons.radio_button_off, color: _reason == r ? t.accent : t.faint),
                const SizedBox(width: 12),
                Text(r, style: TextStyle(fontSize: 15, color: t.text)),
              ]),
            ),
          ),
        if (_reason == 'Other') ...[
          const SizedBox(height: 8),
          EField(controller: _other, hint: 'Tell us a bit more (optional)', maxLines: 2, maxLength: 160),
        ],
      ]),
      bottom: EButton(
        'Cancel booking',
        kind: BtnKind.danger,
        busy: _busy,
        onPressed: _reason == null
            ? null
            : () async {
                final ok = await confirmDialog(
                  context,
                  title: 'Cancel this booking?',
                  message: b.refundable ? 'You\'ll get ${pesoExact(b.amountPaid)} back.' : 'There\'s no refund within 24 hours.',
                  confirm: 'Yes, cancel',
                  danger: true,
                );
                if (ok) _cancel();
              },
      ),
    );
  }
}
