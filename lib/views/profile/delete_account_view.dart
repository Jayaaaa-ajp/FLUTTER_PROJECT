import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../view_models/auth_view_model.dart';
import '../../view_models/bookings_view_model.dart';
import '../../core/ember_tokens.dart';
import '../../core/formatters.dart';
import '../widgets/customer_ui.dart';
import '../widgets/ember_ui.dart';

/// Type DELETE to confirm. Upcoming games are cancelled (refund if >24 h).
class DeleteAccountView extends StatefulWidget {
  const DeleteAccountView({super.key});
  @override
  State<DeleteAccountView> createState() => _DeleteAccountViewState();
}

class _DeleteAccountViewState extends State<DeleteAccountView> {
  final _confirm = TextEditingController();

  @override
  void dispose() {
    _confirm.dispose();
    super.dispose();
  }

  Future<void> _delete() async {
    final auth = context.read<AuthViewModel>();
    final bookings = context.read<BookingsViewModel>();
    final nav = Navigator.of(context);
    final ok = await auth.deleteAccount();
    if (!mounted) return;
    if (!ok) {
      toast(context, auth.error);
      return;
    }
    bookings.clear();
    nav.popUntil((r) => r.isFirst);
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthViewModel>();
    final upcoming = context.watch<BookingsViewModel>().upcoming;
    final t = context.ember;
    final refundable = upcoming.where((b) => b.refundable).fold(0, (s, b) => s + b.amountPaid);
    return EPage(
      title: 'Delete account',
      body: ListView(padding: const EdgeInsets.fromLTRB(24, 8, 24, 24), children: [
        const Center(child: RoundIcon(Icons.delete_outline, danger: true, size: 72)),
        const SizedBox(height: 16),
        Center(child: Text('Delete your Pickleball App account?', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: t.text))),
        const SizedBox(height: 16),
        ECard(
          builder: (s) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            for (final line in [
              'Your name, email and phone are removed.',
              if (upcoming.isNotEmpty)
                '${upcoming.length} upcoming ${upcoming.length == 1 ? 'game is' : 'games are'} cancelled'
                    '${refundable > 0 ? ', and ${pesoExact(refundable)} is refunded (games more than 24 hours away)' : ''}.',
              'Booking records stay for the owner\'s accounting, but without your name.',
              'This can\'t be undone.',
            ])
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Text('•  $line', style: TextStyle(fontSize: 14, height: 1.45, color: s.text2)),
              ),
          ]),
        ),
        const SizedBox(height: 24),
        Text.rich(TextSpan(style: TextStyle(fontSize: 14, color: t.text), children: [
          const TextSpan(text: 'Type '),
          TextSpan(text: 'DELETE', style: TextStyle(fontWeight: FontWeight.w700, color: t.danger)),
          const TextSpan(text: ' to confirm'),
        ])),
        const SizedBox(height: 8),
        EField(controller: _confirm, hint: 'DELETE', onChanged: (_) => setState(() {})),
      ]),
      bottom: EButton(
        'Delete my account',
        kind: BtnKind.danger,
        busy: auth.busy,
        onPressed: _confirm.text.trim() == 'DELETE' ? _delete : null,
      ),
    );
  }
}
