import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../../view_models/auth_view_model.dart';
import '../../core/ember_tokens.dart';
import '../widgets/customer_ui.dart';
import '../widgets/ember_ui.dart';
import 'delete_account_view.dart';

/// RA 10173 (Data Privacy Act): what we keep, get a copy, delete.
class PrivacyDataView extends StatefulWidget {
  const PrivacyDataView({super.key});
  @override
  State<PrivacyDataView> createState() => _PrivacyDataViewState();
}

class _PrivacyDataViewState extends State<PrivacyDataView> {
  bool _busy = false;

  Future<void> _download() async {
    setState(() => _busy = true);
    final data = await context.read<AuthViewModel>().myData();
    if (!mounted) return;
    setState(() => _busy = false);
    if (data == null) {
      toast(context, 'Couldn\'t get your data. Check your internet and try again.');
      return;
    }
    final json = const JsonEncoder.withIndent('  ').convert(data);
    await showEmberSheet<void>(context, (ctx) {
      final s = ctx.ember;
      return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Text('Your data', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: s.text)),
        const SizedBox(height: 6),
        Text('Everything Pickleball App keeps about you. Copy it and paste it into a note or email to keep it.',
            style: TextStyle(fontSize: 14, height: 1.45, color: s.muted)),
        const SizedBox(height: 12),
        Container(
          height: 260,
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(color: s.panel, borderRadius: BorderRadius.circular(12), border: Border.all(color: s.border)),
          child: SingleChildScrollView(
            child: SelectableText(json, style: TextStyle(fontFamily: 'monospace', fontSize: 11, height: 1.4, color: s.text2)),
          ),
        ),
        const SizedBox(height: 16),
        EButton('Copy my data', icon: Icons.copy, height: 52, onPressed: () async {
          await Clipboard.setData(ClipboardData(text: json));
          if (ctx.mounted) Navigator.of(ctx).pop();
          if (mounted) toast(context, 'Copied. Paste it anywhere to keep a copy.');
        }),
      ]);
    });
  }

  @override
  Widget build(BuildContext context) {
    final t = context.ember;
    return EPage(
      title: 'Privacy and my data',
      body: ListView(padding: const EdgeInsets.fromLTRB(24, 8, 24, 32), children: [
        ECard(
          builder: (s) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('What Pickleball App keeps', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: s.text)),
            const SizedBox(height: 10),
            for (final line in const [
              'Your name, email and mobile number',
              'Your bookings, payments and receipt photos',
              'Reports and feedback you send',
              'Your reminder settings',
            ])
              Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Text('•  $line', style: TextStyle(fontSize: 14, height: 1.4, color: s.text2)),
              ),
            const SizedBox(height: 6),
            Text('We use it only to run your bookings. We never sell it. Only the owner can see receipts.',
                style: TextStyle(fontSize: 13, height: 1.45, color: s.muted)),
          ]),
        ),
        const SizedBox(height: 16),
        const NoteLine('Under the Data Privacy Act of 2012 (RA 10173) you can see, copy, fix or delete your data at any time.',
            icon: Icons.gavel_outlined),
        const SizedBox(height: 24),
        const Caps('Your choices'),
        ECard(
          padding: EdgeInsets.zero,
          child: Column(children: [
            MenuRow(icon: Icons.download_outlined, label: _busy ? 'Getting your data…' : 'Download a copy of my data', onTap: _busy ? () {} : _download),
            MenuRow(
              icon: Icons.delete_outline,
              label: 'Delete my account',
              last: true,
              onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const DeleteAccountView())),
            ),
          ]),
        ),
        const SizedBox(height: 16),
        Text('Questions? Use Report a problem and pick "Other".', style: TextStyle(fontSize: 13, color: t.muted)),
      ]),
    );
  }
}
