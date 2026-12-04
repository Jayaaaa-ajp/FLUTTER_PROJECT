import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../view_models/auth_view_model.dart';
import '../../core/ember_tokens.dart';
import '../widgets/customer_ui.dart';
import '../widgets/ember_ui.dart';
import 'auth_field.dart';

class SignUpView extends StatefulWidget {
  const SignUpView({super.key});
  @override
  State<SignUpView> createState() => _SignUpViewState();
}

class _SignUpViewState extends State<SignUpView> {
  final _form = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _phone = TextEditingController();
  final _password = TextEditingController();
  bool _agree = false;

  @override
  void initState() {
    super.initState();
    _password.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    for (final c in [_name, _email, _phone, _password]) {
      c.dispose();
    }
    super.dispose();
  }

  int get _strength {
    final p = _password.text;
    var s = 0;
    if (p.length >= 10) s++;
    if (RegExp(r'\d').hasMatch(p)) s++;
    if (RegExp(r'[^A-Za-z0-9]').hasMatch(p)) s++;
    if (RegExp(r'[A-Z]').hasMatch(p) && RegExp(r'[a-z]').hasMatch(p)) s++;
    return s;
  }

  Future<void> _submit() async {
    if (!_form.currentState!.validate()) return;
    final auth = context.read<AuthViewModel>();
    final ok = await auth.signUp(
      name: _name.text,
      email: _email.text,
      phone: '+63 ${_phone.text.trim()}',
      password: _password.text,
    );
    if (!mounted) return;
    if (ok) {
      Navigator.of(context).popUntil((r) => r.isFirst);
    } else {
      toast(context, auth.error);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = context.ember;
    final busy = context.watch<AuthViewModel>().busy;
    final st = _strength;
    final word = switch (st) { 0 || 1 => 'Weak', 2 => 'Okay', 3 => 'Strong', _ => 'Very strong' };

    return EPage(
      title: '',
      body: Form(
        key: _form,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(24, 0, 24, 16),
          children: [
            Text('Create your account', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w700, height: 1.3, color: t.text)),
            const SizedBox(height: 8),
            Text('We only ask what we need to confirm your booking.', style: TextStyle(fontSize: 15, height: 1.45, color: t.muted)),
            const SizedBox(height: 24),
            AuthField(
              label: 'Full name',
              controller: _name,
              autofill: const [AutofillHints.name],
              validator: (v) => (v == null || v.trim().length < 2) ? 'Enter your name' : null,
            ),
            const SizedBox(height: 16),
            AuthField(
              label: 'Email',
              controller: _email,
              keyboard: TextInputType.emailAddress,
              autofill: const [AutofillHints.email],
              validator: (v) => (v == null || !v.contains('@')) ? 'Enter a valid email' : null,
            ),
            const SizedBox(height: 16),
            AuthField(
              label: 'Mobile number',
              controller: _phone,
              prefixText: '+63',
              hint: '917 555 0142',
              keyboard: TextInputType.phone,
              autofill: const [AutofillHints.telephoneNumberNational],
              validator: (v) {
                final d = (v ?? '').replaceAll(RegExp(r'\D'), '');
                return d.length == 10 && d.startsWith('9') ? null : 'Enter a 10-digit number starting with 9';
              },
            ),
            const SizedBox(height: 16),
            AuthField(
              label: 'Password',
              controller: _password,
              password: true,
              autofill: const [AutofillHints.newPassword],
              validator: (_) => st >= 3 ? null : 'Use at least 10 characters with a number and symbol',
            ),
            const SizedBox(height: 12),
            Row(children: [
              for (var i = 0; i < 4; i++)
                Expanded(
                  child: Container(
                    height: 4,
                    margin: EdgeInsets.only(right: i < 3 ? 4 : 0),
                    decoration: BoxDecoration(color: i < st ? t.accent : t.border, borderRadius: BorderRadius.circular(2)),
                  ),
                ),
            ]),
            const SizedBox(height: 8),
            Text('$word · at least 10 characters with a number and symbol', style: TextStyle(fontSize: 13, color: t.muted)),
            const SizedBox(height: 8),
            CheckRow(
              value: _agree,
              onChanged: (v) => setState(() => _agree = v),
              label: 'I agree to Pickleball App\'s Terms of Use and Booking Policy.',
            ),
            const SizedBox(height: 24),
            EButton('Create account', busy: busy, onPressed: _agree ? _submit : null),
            const SizedBox(height: 8),
            Center(
              child: TextButton(
                onPressed: () => Navigator.of(context).popUntil((r) => r.isFirst),
                child: Text.rich(TextSpan(style: TextStyle(fontSize: 15, color: t.muted), children: [
                  const TextSpan(text: 'Already have an account? '),
                  TextSpan(text: 'Log in', style: TextStyle(fontWeight: FontWeight.w600, color: t.accent)),
                ])),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
