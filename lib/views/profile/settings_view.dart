import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../view_models/auth_view_model.dart';
import '../../core/ember_tokens.dart';
import '../widgets/customer_ui.dart';
import '../widgets/ember_ui.dart';
import 'privacy_data_view.dart';
import 'profile_view.dart' show logOut;

/// Appearance, reminders, login, privacy, about.
class SettingsView extends StatelessWidget {
  const SettingsView({super.key});

  Future<void> _password(BuildContext context) async {
    final auth = context.read<AuthViewModel>();
    final ok = await auth.sendChangePasswordEmail();
    if (context.mounted) {
      toast(context, ok ? 'We sent a link to ${auth.user?.email}. Open it to set a new password.' : auth.error);
    }
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthViewModel>();
    final u = auth.user;
    final t = context.ember;

    Widget toggle(String title, String sub, bool value, ValueChanged<bool> onChanged, {bool last = false}) => Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(border: last ? null : Border(bottom: BorderSide(color: context.ember.surface.border))),
          child: Builder(builder: (c) {
            final s = c.ember;
            return Row(children: [
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(title, style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: s.text)),
                  const SizedBox(height: 2),
                  Text(sub, style: TextStyle(fontSize: 13, color: s.muted)),
                ]),
              ),
              const SizedBox(width: 12),
              EmberSwitch(value: value, onChanged: auth.busy ? null : onChanged),
            ]);
          }),
        );

    return EPage(
      title: 'Settings',
      body: ListView(padding: const EdgeInsets.fromLTRB(24, 8, 24, 32), children: [
        const Caps('Appearance'),
        const ThemeToggle(wide: true),
        const SizedBox(height: 24),
        const Caps('Reminders'),
        ECard(
          padding: EdgeInsets.zero,
          child: Column(children: [
            toggle('Game reminders', 'A heads-up before your booking', u?.gameReminders ?? true,
                (v) => auth.updateNotificationPrefs(gameReminders: v)),
            toggle('Court updates', 'Closures, open play and news from Pickleball App', u?.courtUpdates ?? true,
                (v) => auth.updateNotificationPrefs(courtUpdates: v), last: true),
          ]),
        ),
        if (u?.gameReminders ?? true) ...[
          const SizedBox(height: 12),
          Text('Remind me', style: TextStyle(fontSize: 14, color: t.muted)),
          const SizedBox(height: 8),
          Row(children: [
            for (final (h, label) in const [(1, '1 hour'), (3, '3 hours'), (24, '1 day')]) ...[
              Pill(label, expand: true, radius: 12, height: 44, fontSize: 14, selected: (u?.reminderHours ?? 3) == h,
                  onTap: () => auth.updateNotificationPrefs(reminderHours: h)),
              if (h != 24) const SizedBox(width: 8),
            ],
          ]),
          const SizedBox(height: 8),
          Text('Reminders show in Notifications. Phone pop-ups come in a later update.', style: TextStyle(fontSize: 12, color: t.muted)),
        ],
        const SizedBox(height: 24),
        const Caps('Login'),
        ECard(
          padding: EdgeInsets.zero,
          child: Column(children: [
            toggle('Keep me logged in', 'Off: you log in again each time you open Pickleball App', auth.keepLoggedIn, auth.setKeepLoggedIn),
            MenuRow(icon: Icons.lock_reset, label: 'Change password', onTap: () => _password(context)),
            MenuRow(icon: Icons.phone_android, label: 'Signed in on: This phone', last: true, onTap: () {}),
          ]),
        ),
        const SizedBox(height: 24),
        const Caps('Privacy'),
        ECard(
          padding: EdgeInsets.zero,
          child: MenuRow(
            icon: Icons.shield_outlined,
            label: 'Privacy and my data',
            last: true,
            onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const PrivacyDataView())),
          ),
        ),
        const SizedBox(height: 24),
        const Caps('About'),
        ECard(
          builder: (s) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('Pickleball App', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: s.text)),
            const SizedBox(height: 4),
            Text('Version 1.0.0 · Sitio Kalubihan', style: TextStyle(fontSize: 13, color: s.muted)),
          ]),
        ),
        const SizedBox(height: 24),
        EButton('Log out', kind: BtnKind.dangerGhost, height: 48, onPressed: () => logOut(context)),
      ]),
    );
  }
}
