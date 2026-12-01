import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../view_models/auth_view_model.dart';
import '../../core/ember_tokens.dart';
import '../widgets/customer_ui.dart';
import '../widgets/ember_ui.dart';
import 'auth_field.dart';

class ForgotPasswordView extends StatefulWidget {
  const ForgotPasswordView({super.key});
  @override
  State<ForgotPasswordView> createState() => _ForgotPasswordViewState();
}

class _ForgotPasswordViewState extends State<ForgotPasswordView> {
  final _email = TextEditingController();
  bool _sent = false;
  bool _resent = false;

  @override
  void dispose() {
    _email.dispose();
    super.dispose();
  }

  Future<void> _send({bool again = false}) async {
    if (!_email.text.contains('@')) {
      toast(context, 'Enter the email you used to sign up.');
      return;
    }
    final auth = context.read<AuthViewModel>();
    final ok = await auth.sendPasswordReset(_email.text);
    if (!mounted) return;
    if (ok) {
      setState(() {
        _sent = true;
        _resent = again;
      });
    } else {
      toast(context, auth.error);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = context.ember;
    final busy = context.watch<AuthViewModel>().busy;
    return EPage(
      title: '',
      body: Padding(
        padding: const EdgeInsets.fromLTRB(24, 0, 24, 16),
        child: _sent
            ? Column(children: [
                const Spacer(),
                const RoundIcon(Icons.mail_outline, filled: false, size: 96),
                const SizedBox(height: 24),
                Text('Check your email', style: TextStyle(fontSize: 26, fontWeight: FontWeight.w700, color: t.text)),
                const SizedBox(height: 12),
                Text(
                  'If an account uses ${_email.text.trim()}, a reset link is on its way. The link works for 1 hour.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 15, height: 1.45, color: t.muted),
                ),
                const SizedBox(height: 8),
                TextButton(
                  onPressed: _resent ? null : () => _send(again: true),
                  child: Text(_resent ? 'Sent again. Check your spam folder too.' : 'Didn\'t get it? Resend',
                      style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: t.accent)),
                ),
                const Spacer(),
                EButton('Back to log in', onPressed: () => Navigator.of(context).pop()),
              ])
            : Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                const SizedBox(height: 16),
                Align(
                  alignment: Alignment.centerLeft,
                  child: ECard(
                    radius: 20,
                    padding: const EdgeInsets.all(18),
                    builder: (s) => Icon(Icons.lock_outline, size: 28, color: s.accent),
                  ),
                ),
                const SizedBox(height: 24),
                Text('Forgot your password?', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w700, color: t.text)),
                const SizedBox(height: 8),
                Text('Enter the email you used to sign up. We\'ll send you a link to make a new password.',
                    style: TextStyle(fontSize: 15, height: 1.45, color: t.muted)),
                const SizedBox(height: 32),
                AuthField(label: 'Email', controller: _email, keyboard: TextInputType.emailAddress, autofill: const [AutofillHints.email]),
                const Spacer(),
                EButton('Send reset link', busy: busy, onPressed: _send),
              ]),
      ),
    );
  }
}
