import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../view_models/booking_flow_view_model.dart';
import '../../core/ember_tokens.dart';
import '../../core/formatters.dart';
import '../../models/booking_draft.dart';
import '../widgets/customer_ui.dart';
import '../widgets/ember_ui.dart';
import 'booking_flow.dart';
import 'payment_view.dart';

/// Step 2 of 3 — slot is held; players, paddles, note, 50% to pay now.
class ReviewView extends StatefulWidget {
  const ReviewView({super.key});
  @override
  State<ReviewView> createState() => _ReviewViewState();
}

class _ReviewViewState extends State<ReviewView> {
  late final _note = TextEditingController(text: context.read<BookingFlowViewModel>().draft?.note ?? '');

  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  Future<void> _next() async {
    final flow = context.read<BookingFlowViewModel>();
    flow.setNote(_note.text.trim());
    final ok = await flow.saveReview();
    if (!mounted) return;
    if (ok) {
      pushFlowStep(context, const PaymentView());
    } else {
      toast(context, flow.error);
    }
  }

  @override
  Widget build(BuildContext context) {
    final flow = context.watch<BookingFlowViewModel>();
    final d = flow.draft;
    final t = context.ember;
    if (d == null) return const EPage(body: SizedBox());
    final p = flow.pricing;
    final half = p.downPayment(d.total(p));

    return EPage(
      title: 'Review booking',
      trailing: Text('Step 2 of 3', style: TextStyle(fontSize: 13, color: t.muted)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
        children: [
          HoldBanner(left: flow.holdLeft, expired: flow.holdExpired),
          const SizedBox(height: 16),
          ECard(
            padding: EdgeInsets.zero,
            builder: (s) => Column(children: [
              Container(
                padding: const EdgeInsets.fromLTRB(16, 12, 4, 12),
                decoration: BoxDecoration(border: Border(bottom: BorderSide(color: s.border))),
                child: Row(children: [
                  Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(d.court.name, style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: s.text)),
                      const SizedBox(height: 4),
                      Text('Ember Pickleball · Sitio Kalubihan', style: TextStyle(fontSize: 14, color: s.muted)),
                    ]),
                  ),
                  TextButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: Text('Change', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: s.accent)),
                  ),
                ]),
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(children: [
                  IconLine(Icons.calendar_today_outlined, longDate(d.date)),
                  const SizedBox(height: 12),
                  IconLine(Icons.schedule, '${timeRange(d.startHour, d.hours)} · ${hoursLabel(d.hours)}'),
                ]),
              ),
            ]),
          ),
          const SizedBox(height: 16),
          ECard(
            padding: EdgeInsets.zero,
            child: Column(children: [
              CounterRow(
                title: 'Players',
                sub: 'Up to ${BookingDraft.maxPlayers}, no extra charge',
                value: d.players,
                min: 1,
                max: BookingDraft.maxPlayers,
                onChanged: flow.setPlayers,
              ),
              CounterRow(
                title: 'Paddle rental',
                sub: '${peso(p.paddleFee)} each, with balls',
                value: d.paddles,
                min: 0,
                max: BookingDraft.maxPaddles,
                onChanged: flow.setPaddles,
                last: true,
              ),
            ]),
          ),
          const SizedBox(height: 16),
          Text.rich(TextSpan(style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: t.text), children: [
            const TextSpan(text: 'Note for the front desk '),
            TextSpan(text: '(optional)', style: TextStyle(fontWeight: FontWeight.w400, color: t.muted)),
          ])),
          const SizedBox(height: 8),
          EField(controller: _note, hint: 'Example: First time playing, please show us around', maxLines: 2, maxLength: 160),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(16), border: Border.all(color: t.border)),
            child: Column(children: [
              _Row('Court · ${d.rateLine(p)}', peso(d.courtTotal(p))),
              const SizedBox(height: 10),
              _Row('Paddles · ${d.paddles} × ${peso(p.paddleFee)}', peso(d.paddleTotal(p))),
              Divider(height: 24, color: t.border),
              _Row('Total', peso(d.total(p)), bold: true),
              const SizedBox(height: 10),
              _Row('Pay now · 50% down', peso(half), accent: true),
            ]),
          ),
          const SizedBox(height: 16),
          const NoteLine(
            'Pay 50% now to lock the court and upload your receipt. Pay the rest before your game. Free cancel or one '
            'reschedule up to 24 hours before. Refunds go back to the same GCash, Maya or bank account within 5–7 banking '
            'days. No refund within 24 hours.',
          ),
        ],
      ),
      bottom: flow.holdExpired
          ? EButton('Pick a new time', onPressed: () => Navigator.of(context).pop())
          : EButton('Continue · pay 50% (${peso(half)})', busy: flow.busy, onPressed: _next),
    );
  }
}

class _Row extends StatelessWidget {
  const _Row(this.label, this.value, {this.bold = false, this.accent = false});
  final String label;
  final String value;
  final bool bold;
  final bool accent;
  @override
  Widget build(BuildContext context) {
    final t = context.ember;
    final style = TextStyle(
      fontSize: bold ? 17 : 15,
      fontWeight: bold ? FontWeight.w700 : accent ? FontWeight.w600 : FontWeight.w400,
      color: accent ? t.accent : t.text,
    );
    return Row(children: [
      Expanded(child: Text(label, style: bold || accent ? style : style.copyWith(color: t.muted))),
      Text(value, style: style),
    ]);
  }
}
