import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'view_models/admin_lock_view_model.dart';
import 'view_models/auth_view_model.dart';
import 'view_models/theme_view_model.dart';
import 'core/ember_tokens.dart';
import 'views/admin/admin_gate.dart';
import 'views/auth/consent_view.dart';
import 'views/auth/login_view.dart';
import 'views/auth/splash_view.dart';
import 'views/auth/welcome_view.dart';
import 'views/home/shell_view.dart';
import 'views/states/offline_view.dart';
import 'views/widgets/ember_ui.dart';

class EmberApp extends StatelessWidget {
  const EmberApp({super.key});

  @override
  Widget build(BuildContext context) {
    final lock = context.read<AdminLockViewModel>();
    final dark = context.watch<ThemeViewModel>().dark;
    return MaterialApp(
      title: 'Ember Pickleball',
      debugShowCheckedModeBanner: false,
      theme: EmberTokens.theme(dark: dark),
      // Any tap restarts the admin auto-lock timer (no-op in the player app).
      builder: (context, child) => Listener(
        behavior: HitTestBehavior.translucent,
        onPointerDown: (_) => lock.touch(),
        child: child,
      ),
      home: const _AuthGate(),
    );
  }
}

/// Shows the right screen for where the user is: welcome, login,
/// privacy consent, reminders prompt, the player app, or the owner's admin app.
class _AuthGate extends StatelessWidget {
  const _AuthGate();

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthViewModel>();
    if (auth.stage == AuthStage.signedOut || auth.stage == AuthStage.onboarding) {
      // Next owner sign-in starts at the PIN again.
      WidgetsBinding.instance.addPostFrameCallback((_) {
        final lock = context.read<AdminLockViewModel>();
        if (lock.uid.isNotEmpty) lock.detach();
      });
    }
    final child = switch (auth.stage) {
      AuthStage.loading => const SplashView(),
      AuthStage.onboarding => const WelcomeView(),
      AuthStage.signedOut => const LoginView(),
      AuthStage.needsPrivacy => const ConsentView(),
      AuthStage.ready when auth.adminMode && auth.isOwner => const AdminGate(),
      AuthStage.ready when auth.askNotifications => const NotifPermissionView(),
      AuthStage.ready => const ShellView(),
      AuthStage.error => EPage(
          body: Column(children: [
            Expanded(child: OfflineView(onRetry: auth.retry)),
            EButton('Log out', kind: BtnKind.ghost, height: 48, onPressed: auth.signOut),
            const SizedBox(height: 16),
          ]),
        ),
    };
    return AnimatedSwitcher(duration: const Duration(milliseconds: 250), child: child);
  }
}
