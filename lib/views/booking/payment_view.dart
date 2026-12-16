import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../../view_models/booking_flow_view_model.dart';
import '../../core/ember_tokens.dart';
import '../../core/formatters.dart';
import '../../models/player.dart';
import '../widgets/customer_ui.dart';
import '../widgets/ember_ui.dart';
import 'booking_flow.dart';
import 'processing_view.dart';

/// Step 3 of 3 — 50% or full, GCash or bank (InstaPay) QR, upload receipt (BR-05).
class PaymentView extends StatelessWidget {
  const PaymentView({super.key});

  Future<void> _showAccount(BuildContext context) async {
    final flow = context.read<BookingFlowViewModel>();
    final a = flow.accounts;
    final m = flow.method;
    await showEmberSheet<void>(context, (ctx) {
      final s = ctx.ember;
      var copied = false;
      return StatefulBuilder(
        builder: (ctx, set) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Pay with ${m.label}',
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: s.text),
                    ),
                  ),
                  IconButton(
                    tooltip: 'Close',
                    onPressed: () => Navigator.of(ctx).pop(),
                    icon: Icon(Icons.close, color: s.muted),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                decoration: BoxDecoration(
                  color: s.accentSoft,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: s.accentBorder),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Text('Amount to send', style: TextStyle(fontSize: 14, color: s.accentStrong)),
                    ),
                    Text(
                      pesoExact(flow.payNow),
                      style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: s.accent),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              Center(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(maxHeight: MediaQuery.of(ctx).size.height * 0.42),
                    child: InteractiveViewer(
                      minScale: 1,
                      maxScale: 4,
                      child: Image.asset(m.qrAsset, fit: BoxFit.contain, semanticLabel: '${m.label} QR code'),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Paying on this same phone? Screenshot the QR, then in GCash or your bank app choose Scan QR → Upload QR.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 12, height: 1.4, color: s.muted),
              ),
              if (a.accountName != null) ...[
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: Text('Account name', style: TextStyle(fontSize: 14, color: s.muted)),
                    ),
                    Text(a.accountName!, style: TextStyle(fontSize: 14, color: s.text)),
                  ],
                ),
              ],
              if ((m == PayMethod.gcash ? a.gcashNumber : a.bankAccount) != null) ...[
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: Text(m.numberLabel(a), style: TextStyle(fontSize: 14, color: s.muted)),
                    ),
                    Text(
                      m.number(a),
                      style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: s.text),
                    ),
                    const SizedBox(width: 8),
                    OutlinedButton(
                      onPressed: () async {
                        await Clipboard.setData(ClipboardData(text: m.number(a)));
                        set(() => copied = true);
                      },
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size(0, 32),
                        foregroundColor: s.accent,
                        side: BorderSide(color: s.border),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      ),
                      child: Text(copied ? 'Copied' : 'Copy', style: const TextStyle(fontSize: 12)),
                    ),
                  ],
                ),
              ],
              const SizedBox(height: 12),
              for (final (i, step) in [
                m == PayMethod.gcash
                    ? 'Open GCash and scan the QR above.'
                    : 'Open your bank or e-wallet app and scan the InstaPay QR above.',
                'Send exactly ${pesoExact(flow.payNow)}.',
                'Screenshot your receipt and upload it.',
              ].indexed)
                Padding(
                  padding: const EdgeInsets.only(bottom: 4),
                  child: Text('${i + 1}.  $step', style: TextStyle(fontSize: 13, height: 1.5, color: s.text2)),
                ),
              const SizedBox(height: 12),
              EButton('I\'ve paid · upload receipt', height: 50, fontSize: 15, onPressed: () => Navigator.of(ctx).pop()),
            ],
          );
        },
      );
    });
  }

  Future<void> _pick(BuildContext context) async {
    final flow = context.read<BookingFlowViewModel>();
    final r = await pickPhoto(context);
    if (r != null) flow.setReceipt(r.base64, r.name);
  }

  Future<void> _submit(BuildContext context) async {
    pushFlowStep(context, const ProcessingView(), replace: false);
  }

  @override
  Widget build(BuildContext context) {
    final flow = context.watch<BookingFlowViewModel>();
    final d = flow.draft;
    final t = context.ember;
    if (d == null) return const EPage(body: SizedBox());
    final total = flow.total;

    return EPage(
      title: 'Payment',
      trailing: Text('Step 3 of 3', style: TextStyle(fontSize: 13, color: t.muted)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
        children: [
          Center(
            child: Column(
              children: [
                const SizedBox(height: 8),
                Text('Pay now · ${flow.payFull ? 'full payment' : '50% down payment'}', style: TextStyle(fontSize: 14, color: t.muted)),
                const SizedBox(height: 4),
                Text(
                  pesoExact(flow.payNow),
                  style: TextStyle(fontSize: 40, fontWeight: FontWeight.w700, color: t.text),
                ),
                const SizedBox(height: 8),
                Text(
                  'Total ${pesoExact(total)} · ${flow.payFull ? 'nothing left to pay at the court' : 'balance ${pesoExact(flow.balance)} before your game'}',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 14, color: t.muted),
                ),
                const SizedBox(height: 4),
                Text(
                  '${d.court.name} · ${shortDate(d.date)} · ${timeRange(d.startHour, d.hours)}',
                  style: TextStyle(fontSize: 14, color: t.muted),
                ),
                const SizedBox(height: 12),
                ECard(
                  radius: 999,
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  color: (s) => flow.holdExpired ? s.dangerSoft : s.accentSoft,
                  borderColor: (s) => Colors.transparent,
                  builder: (s) => Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.schedule, size: 16, color: flow.holdExpired ? s.danger : s.accent),
                      const SizedBox(width: 6),
                      Text(
                        flow.holdExpired ? 'Hold ran out' : 'Held for ${countdown(flow.holdLeft)}',
                        style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: flow.holdExpired ? s.danger : s.accent),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          const H2('How much do you want to pay now?', size: 16),
          const SizedBox(height: 8),
          for (final (full, label, sub, amt) in [
            (false, '50% down payment', 'Pay the rest at the court', flow.pricing.downPayment(total)),
            (true, 'Pay in full', 'Nothing to pay at the court', total),
          ]) ...[
            ECard(
              radius: 14,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              borderColor: (s) => flow.payFull == full ? s.accent : s.border,
              onTap: () => flow.setPayFull(full),
              builder: (s) => Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          label,
                          style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: s.text),
                        ),
                        const SizedBox(height: 2),
                        Text(sub, style: TextStyle(fontSize: 12, color: s.muted)),
                      ],
                    ),
                  ),
                  Text(
                    pesoExact(amt),
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: s.accent),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
          ],
          const SizedBox(height: 16),
          const H2('Pay with', size: 16),
          const SizedBox(height: 12),
          for (final m in PayMethod.values) ...[
            ECard(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              borderColor: (s) => flow.method == m ? s.accent : s.border,
              onTap: () {
                flow.selectMethod(m);
                _showAccount(context);
              },
              builder: (s) => Row(
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(color: s.track, borderRadius: BorderRadius.circular(12)),
                    child: Icon(m == PayMethod.bank ? Icons.account_balance_outlined : Icons.phone_iphone, color: s.accent),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          m.label,
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: s.text),
                        ),
                        const SizedBox(height: 2),
                        Text(m.hint, style: TextStyle(fontSize: 13, color: s.muted)),
                      ],
                    ),
                  ),
                  Icon(
                    flow.method == m ? Icons.radio_button_checked : Icons.radio_button_off,
                    color: flow.method == m ? s.accent : s.faint,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
          ],
          const NoteLine(
            'Tap a payment option to see Pickleball App\'s QR code and account. Never share your PIN or OTP with anyone.',
            icon: Icons.verified_user_outlined,
          ),
          const SizedBox(height: 16),
          EButton(
            'Show ${flow.method.label} QR and account',
            kind: BtnKind.accentOutline,
            height: 48,
            fontSize: 15,
            onPressed: () => _showAccount(context),
          ),
          const SizedBox(height: 24),
          Text.rich(
            TextSpan(
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: t.text),
              children: [
                const TextSpan(text: 'Upload your receipt '),
                TextSpan(
                  text: '*',
                  style: TextStyle(color: t.danger),
                ),
              ],
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'After paying, add a screenshot of your receipt. The owner checks it.',
            style: TextStyle(fontSize: 13, height: 1.45, color: t.muted),
          ),
          const SizedBox(height: 10),
          PhotoPickerBox(fileName: flow.receiptName, onPick: () => _pick(context), onRemove: () => flow.setReceipt(null, null)),
        ],
      ),
      bottom: flow.holdExpired
          ? EButton(
              'Pick a new time',
              onPressed: () => Navigator.of(context)
                ..pop()
                ..pop(),
            )
          : flow.receiptBase64 == null
          ? const EButton('Upload your receipt to continue', onPressed: null)
          : EButton(
              flow.payFull ? 'Submit ${pesoExact(flow.payNow)} full payment' : 'Submit ${pesoExact(flow.payNow)} down payment',
              icon: Icons.lock_outline,
              onPressed: () => _submit(context),
            ),
    );
  }
}
