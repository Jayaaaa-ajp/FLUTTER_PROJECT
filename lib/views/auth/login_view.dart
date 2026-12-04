import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../view_models/auth_view_model.dart';
import '../../core/ember_tokens.dart';
import '../admin/admin_pin_view.dart' show EmberMark;
import '../widgets/customer_ui.dart';
import '../widgets/ember_ui.dart';
import 'auth_field.dart';
import 'forgot_password_view.dart';
import 'signup_view.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});
  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final _form = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _login() async {
    if (!_form.currentState!.validate()) return;
    final auth = context.read<AuthViewModel>();
    final ok = await auth.signIn(_email.text, _password.text);
    if (!ok && mounted) toast(context, auth.error);
  }

  Future<void> _google() async {
    final auth = context.read<AuthViewModel>();
    final ok = await auth.signInWithGoogle();
    if (!ok && mounted) toast(context, auth.error);
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthViewModel>();
    final t = context.ember;
    final admin = auth.wantsAdmin;

    return EPage(
      body: Form(
        key: _form,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
          children: [
            Row(children: [
              const EmberMark(size: 56),
              const Spacer(),
              if (admin) const AdminTag(),
              const SizedBox(width: 10),
              const ThemeToggle(),
            ]),
            const SizedBox(height: 32),
            Text(admin ? 'Owner login' : 'Welcome back',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.w700, height: 1.3, color: t.text)),
            const SizedBox(height: 8),
            Text(
              admin ? 'Log in with the Pickleball App owner account. You\'ll enter your admin PIN next.' : 'Log in to book Court 1 or Court 2.',
              style: TextStyle(fontSize: 15, height: 1.45, color: t.muted),
            ),
            const SizedBox(height: 32),
            AuthField(
              label: 'Email',
              controller: _email,
              icon: Icons.mail_outline,
              keyboard: TextInputType.emailAddress,
              autofill: const [AutofillHints.email],
              validator: (v) => (v == null || !v.contains('@')) ? 'Enter your email' : null,
            ),
            const SizedBox(height: 16),
            AuthField(
              label: 'Password',
              controller: _password,
              icon: Icons.lock_outline,
              password: true,
              autofill: const [AutofillHints.password],
              onSubmitted: (_) => _login(),
              validator: (v) => (v == null || v.isEmpty) ? 'Enter your password' : null,
            ),
            const SizedBox(height: 8),
            Row(children: [
              EmberSwitch(value: auth.keepLoggedIn, onChanged: auth.setKeepLoggedIn),
              const SizedBox(width: 12),
              Expanded(child: Text('Keep me logged in', style: TextStyle(fontSize: 14, color: t.text))),
              TextButton(
                onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const ForgotPasswordView())),
                child: Text('Forgot password?', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: t.accent)),
              ),
            ]),
            const SizedBox(height: 32),
            EButton('Log in', busy: auth.busy, onPressed: _login),
            const SizedBox(height: 16),
            Row(children: [
              Expanded(child: Divider(color: t.border)),
              Padding(padding: const EdgeInsets.symmetric(horizontal: 12), child: Text('or', style: TextStyle(fontSize: 13, color: t.muted2))),
              Expanded(child: Divider(color: t.border)),
            ]),
            const SizedBox(height: 16),
            SizedBox(
              height: 56,
              child: Material(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                child: InkWell(
                  borderRadius: BorderRadius.circular(16),
                  onTap: auth.busy ? null : _google,
                  child: const Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                    Text('G', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: Color(0xFF4285F4))),
                    SizedBox(width: 12),
                    Flexible(
                      child: Text('Continue with Google',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Color(0xFF1F1F1F))),
                    ),
                  ]),
                ),
              ),
            ),
            const SizedBox(height: 16),
            if (!admin)
              Center(
                child: TextButton(
                  onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const SignUpView())),
                  child: Text.rich(TextSpan(style: TextStyle(fontSize: 15, color: t.muted), children: [
                    const TextSpan(text: 'New to Pickleball App? '),
                    TextSpan(text: 'Create an account', style: TextStyle(fontWeight: FontWeight.w600, color: t.accent)),
                  ])),
                ),
              ),
            Center(
              child: TextButton.icon(
                onPressed: admin ? auth.cancelAdminLogin : auth.requestAdminLogin,
                icon: Icon(admin ? Icons.person_outline : Icons.lock_outline, size: 18, color: t.muted2),
                label: Text(admin ? 'Player? Customer login' : 'Owner? Admin login',
                    style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: t.muted2)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
