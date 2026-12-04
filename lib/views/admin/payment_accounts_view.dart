import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../view_models/admin_view_model.dart';
import '../../core/ember_tokens.dart';
import '../../models/player.dart';
import '../widgets/ember_ui.dart';

/// Where players send money. Shown on the customer Payment screen.
class PaymentAccountsView extends StatefulWidget {
  const PaymentAccountsView({super.key});
  @override
  State<PaymentAccountsView> createState() => _PaymentAccountsViewState();
}

class _PaymentAccountsViewState extends State<PaymentAccountsView> {
  late final PaymentAccounts _a = context.read<AdminViewModel>().paymentAccounts;
  late final _name = TextEditingController(text: _a.accountName ?? '');
  late final _gcash = TextEditingController(text: _a.gcashNumber ?? '');
  late final _maya = TextEditingController(text: _a.mayaNumber ?? '');
  late final _bank = TextEditingController(text: _a.bankName ?? '');
  late final _acct = TextEditingController(text: _a.bankAccount ?? '');
  bool _busy = false;

  @override
  void dispose() {
    for (final c in [_name, _gcash, _maya, _bank, _acct]) {
      c.dispose();
    }
    super.dispose();
  }

  String? _v(TextEditingController c) => c.text.trim().isEmpty ? null : c.text.trim();

  Future<void> _save() async {
    setState(() => _busy = true);
    final err = await context.read<AdminViewModel>().savePaymentAccounts(PaymentAccounts(
          accountName: _v(_name),
          gcashNumber: _v(_gcash),
          mayaNumber: _v(_maya),
          bankName: _v(_bank),
          bankAccount: _v(_acct),
        ));
    if (!mounted) return;
    setState(() => _busy = false);
    toast(context, err ?? 'Saved. Players see these on the Payment screen.');
    if (err == null) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final t = context.ember;
    return EPage(
      title: 'Payment accounts',
      trailing: const AdminTag(),
      body: ListView(padding: const EdgeInsets.fromLTRB(24, 8, 24, 24), children: [
        const InfoBanner('Players send their down payment here, then upload the receipt. Double-check every number.'),
        const SizedBox(height: 20),
        EField(controller: _name, label: 'Account name', hint: 'Juan Dela Cruz · Pickleball App'),
        const SizedBox(height: 16),
        EField(controller: _gcash, label: 'GCash number', hint: '0917 123 4567', keyboard: TextInputType.phone),
        const SizedBox(height: 16),
        EField(controller: _maya, label: 'Maya number', hint: '0917 123 4567', keyboard: TextInputType.phone),
        const SizedBox(height: 16),
        EField(controller: _bank, label: 'Bank name', hint: 'BDO'),
        const SizedBox(height: 16),
        EField(controller: _acct, label: 'Bank account number', hint: '0012 3456 7890', keyboard: TextInputType.number),
        const SizedBox(height: 16),
        Text('QR images: players see a placeholder for now. Add your real QR codes in a later update.',
            style: TextStyle(fontSize: 13, color: t.muted)),
      ]),
      bottom: EButton('Save accounts', busy: _busy, onPressed: _save),
    );
  }
}
