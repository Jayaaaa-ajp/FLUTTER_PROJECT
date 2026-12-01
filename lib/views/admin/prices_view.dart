import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../view_models/admin_view_model.dart';
import '../../core/ember_tokens.dart';
import '../../core/formatters.dart';
import '../../models/pricing.dart';
import '../widgets/ember_ui.dart';
import 'payment_accounts_view.dart';

/// Courts and prices: four hourly time frames (BR-04) and the business rules.
class PricesView extends StatefulWidget {
  const PricesView({super.key});
  @override
  State<PricesView> createState() => _PricesViewState();
}

class _PricesViewState extends State<PricesView> {
  late final List<int> _rates = [...context.read<AdminViewModel>().pricing.rates];
  late List<int> _saved = [..._rates];
  bool _busy = false;
  String _msg = '';
  bool _rulesOpen = false;

  static const _rules = [
    ('BR-01', 'Two courts, Court 1 and Court 2, open 6 AM – 10 PM daily at Sitio Kalubihan.'),
    ('BR-02', 'A booking is 1 to 3 hours. Every booked hour is locked to that player.'),
    ('BR-03', 'A start time is open only if all hours in the booking are free.'),
    ('BR-04', 'Hourly price follows 4 time frames: 6–9 AM, 10 AM–1 PM, 2–5 PM, 6 PM onwards.'),
    ('BR-05', 'To book, pay 50% down or pay in full by GCash, Maya or bank transfer, and upload the receipt.'),
    ('BR-06', 'The slot is held 10 minutes while paying. Unpaid holds are released.'),
    ('BR-07', 'The owner checks the receipt. The other 50% is paid before the game.'),
    ('BR-08', 'Free cancel or one reschedule up to 24 hours before. No refund after that.'),
    ('BR-09', 'Up to 4 players per court. Paddle rental is ₱80 each.'),
    ('BR-10', 'Check in 10 minutes early with the booking QR.'),
    ('BR-11', 'A booking is cancelled automatically if the player is 30 minutes late and not checked in, unless '
        'they told us they will be late at least 1 hour before the start time.'),
    ('BR-12', 'Open play costs ₱100 per head, paid in full online. The court is closed to normal bookings during open play.'),
  ];

  void _step(int i, int d) => setState(() {
        _rates[i] = (_rates[i] + d).clamp(100, 2000);
        _msg = '';
      });

  Future<void> _save() async {
    setState(() => _busy = true);
    final err = await context.read<AdminViewModel>().savePrices(_rates);
    if (!mounted) return;
    setState(() {
      _busy = false;
      if (err == null) {
        _saved = [..._rates];
        _msg = 'Saved. Customer app now shows the new prices.';
      } else {
        _msg = err;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final t = context.ember;
    final p = context.watch<AdminViewModel>().pricing;
    final dirty = _rates.join() != _saved.join();

    return EPage(
      title: 'Courts and prices',
      body: ListView(
        padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
        children: [
          const Caps('Hourly price · both courts'),
          ECard(
            padding: EdgeInsets.zero,
            builder: (s) => Column(children: [
              for (var i = 0; i < 4; i++)
                Container(
                  constraints: const BoxConstraints(minHeight: 76),
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  decoration: BoxDecoration(border: i == 3 ? null : Border(bottom: BorderSide(color: s.border))),
                  child: Row(children: [
                    Icon(i == 3 ? Icons.dark_mode_outlined : Icons.light_mode_outlined, size: 22, color: s.accent),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.center, children: [
                        Text(Pricing.bands[i].label, style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: s.text)),
                        const SizedBox(height: 2),
                        Text(Pricing.bands[i].name, style: TextStyle(fontSize: 13, color: s.muted)),
                      ]),
                    ),
                    ValueStepper(
                      value: peso(_rates[i]),
                      onMinus: _rates[i] > 100 ? () => _step(i, -50) : null,
                      onPlus: _rates[i] < 2000 ? () => _step(i, 50) : null,
                    ),
                  ]),
                ),
            ]),
          ),
          const SizedBox(height: 8),
          Text('Changes ₱50 at a time. Bookings already paid keep the price they paid.',
              style: TextStyle(fontSize: 13, height: 1.45, color: t.muted2)),
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: t.border),
            ),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Caps('Customers will see'),
              FlexGrid(
                columns: 2,
                children: [
                  for (var i = 0; i < 4; i++)
                    ECard(
                      radius: 12,
                      padding: const EdgeInsets.all(12),
                      borderColor: (s) => s.card,
                      builder: (s) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text(Pricing.bands[i].label, style: TextStyle(fontSize: 12, color: s.muted)),
                        const SizedBox(height: 4),
                        Text('${peso(_rates[i])} /hr', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: s.text)),
                      ]),
                    ),
                ],
              ),
              const SizedBox(height: 12),
              Text('Example: 5 PM for 2 hours = ${peso(_rates[2] + _rates[3])}', style: TextStyle(fontSize: 13, color: t.muted)),
            ]),
          ),
          const SizedBox(height: 24),
          const Caps('Where players pay'),
          ECard(
            padding: EdgeInsets.zero,
            child: MenuRow(
              icon: Icons.account_balance_wallet_outlined,
              label: 'GCash, Maya and bank accounts',
              last: true,
              onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const PaymentAccountsView())),
            ),
          ),
          const SizedBox(height: 24),
          const Caps('Business rules'),
          ECard(
            builder: (s) => Column(children: [
              for (final (k, v) in [
                ('Open hours', '${hourLabel(p.openHour)} – ${hourLabel(p.closeHour)}'),
                ('Booking length', '1 to ${p.maxHours} hours'),
                ('Slot held while paying', '${p.holdMinutes} minutes'),
                ('Free cancel or reschedule', '24 hrs before'),
                ('Down payment to book', '${p.downPaymentPercent}% or full + receipt'),
                ('Payment', 'GCash, Maya, bank'),
              ])
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 6),
                  child: Row(children: [
                    Expanded(child: Text(k, style: TextStyle(fontSize: 14, color: s.muted))),
                    Text(v, style: TextStyle(fontSize: 14, color: s.text)),
                  ]),
                ),
            ]),
          ),
          const SizedBox(height: 8),
          InkWell(
            onTap: () => setState(() => _rulesOpen = !_rulesOpen),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Row(children: [
                Text('See all 12 business rules', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: t.accent)),
                Icon(_rulesOpen ? Icons.expand_less : Icons.expand_more, color: t.accent),
              ]),
            ),
          ),
          if (_rulesOpen)
            for (final (id, text) in _rules)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Text.rich(TextSpan(style: TextStyle(fontSize: 13, height: 1.45, color: t.text2), children: [
                  TextSpan(text: '$id ', style: const TextStyle(fontWeight: FontWeight.w700)),
                  TextSpan(text: text),
                ])),
              ),
        ],
      ),
      bottom: Column(mainAxisSize: MainAxisSize.min, children: [
        Builder(builder: (c) => SizedBox(
              height: 22,
              child: Text(_msg, textAlign: TextAlign.center, style: TextStyle(fontSize: 13, color: c.ember.accent)),
            )),
        const SizedBox(height: 4),
        EButton('Save prices', busy: _busy, onPressed: dirty ? _save : null),
      ]),
    );
  }
}
