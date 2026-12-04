import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../view_models/auth_view_model.dart';
import '../../view_models/bookings_view_model.dart';
import '../../view_models/notifications_view_model.dart';
import '../../core/ember_tokens.dart';
import '../../core/formatters.dart';
import '../help/my_reports_view.dart';
import '../help/open_play_view.dart';
import '../help/report_problem_view.dart';
import '../help/send_feedback_view.dart';
import '../widgets/ember_ui.dart';
import 'edit_profile_view.dart';
import 'notifications_view.dart';
import 'privacy_data_view.dart';
import 'settings_view.dart';

/// Profile tab: who you are, help, settings, owner's admin switch.
class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  void _go(BuildContext context, Widget v) => Navigator.of(context).push(MaterialPageRoute(builder: (_) => v));

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthViewModel>();
    final u = auth.user;
    final unread = context.watch<NotificationsViewModel>().unread;
    final games = context.watch<BookingsViewModel>().all.where((b) => b.status == 'paid' || b.status == 'checked_in').length;
    final t = context.ember;
    final name = u?.name ?? 'Player';

    return EPage(
      title: 'Profile',
      back: false,
      trailing: const ThemeToggle(),
      body: ListView(padding: const EdgeInsets.fromLTRB(24, 8, 24, 32), children: [
        ECard(
          onTap: () => _go(context, const EditProfileView()),
          builder: (s) => Row(children: [
            CircleAvatar(
              radius: 30,
              backgroundColor: s.accent,
              child: Text(initials(name), style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: s.onAccent)),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(name, style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: s.text)),
                const SizedBox(height: 2),
                Text(u?.email ?? '', maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(fontSize: 14, color: s.muted)),
                if (u?.phone != null && u!.phone!.isNotEmpty) ...[
                  const SizedBox(height: 2),
                  Text(u.phone!, style: TextStyle(fontSize: 14, color: s.muted)),
                ],
              ]),
            ),
            Text('Edit', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: s.accent)),
          ]),
        ),
        const SizedBox(height: 12),
        Text('$games ${games == 1 ? 'game' : 'games'} booked at Pickleball App', style: TextStyle(fontSize: 13, color: t.muted)),
        if (auth.isOwner) ...[
          const SizedBox(height: 20),
          ECard(
            color: (s) => s.accentSoft,
            borderColor: (s) => s.accentBorder,
            onTap: auth.openAdmin,
            builder: (s) => Row(children: [
              Icon(Icons.admin_panel_settings_outlined, color: s.accent),
              const SizedBox(width: 12),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('Open admin app', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: s.text)),
                  const SizedBox(height: 2),
                  Text('Owner only · needs your PIN', style: TextStyle(fontSize: 13, color: s.muted)),
                ]),
              ),
              Icon(Icons.chevron_right, color: s.accent),
            ]),
          ),
        ],
        const SizedBox(height: 24),
        const Caps('Play'),
        ECard(
          padding: EdgeInsets.zero,
          child: Column(children: [
            MenuRow(icon: Icons.notifications_none, label: 'Notifications', badge: unread, onTap: () => _go(context, const NotificationsView())),
            MenuRow(icon: Icons.groups_outlined, label: 'Open play', last: true, onTap: () => _go(context, const OpenPlayView())),
          ]),
        ),
        const SizedBox(height: 24),
        const Caps('Help'),
        ECard(
          padding: EdgeInsets.zero,
          child: Column(children: [
            MenuRow(icon: Icons.report_gmailerrorred_outlined, label: 'Report a problem', onTap: () => _go(context, const ReportProblemView())),
            MenuRow(icon: Icons.inbox_outlined, label: 'My reports', onTap: () => _go(context, const MyReportsView())),
            MenuRow(icon: Icons.rate_review_outlined, label: 'Send feedback', last: true, onTap: () => _go(context, const SendFeedbackView())),
          ]),
        ),
        const SizedBox(height: 24),
        const Caps('Account'),
        ECard(
          padding: EdgeInsets.zero,
          child: Column(children: [
            MenuRow(icon: Icons.settings_outlined, label: 'Settings', onTap: () => _go(context, const SettingsView())),
            MenuRow(icon: Icons.shield_outlined, label: 'Privacy and my data', last: true, onTap: () => _go(context, const PrivacyDataView())),
          ]),
        ),
        const SizedBox(height: 24),
        EButton('Log out', kind: BtnKind.dangerGhost, height: 48, onPressed: () => logOut(context)),
      ]),
    );
  }
}

Future<void> logOut(BuildContext context) async {
  final ok = await confirmDialog(context, title: 'Log out?', message: 'You can log back in any time with the same account.', confirm: 'Log out');
  if (!ok || !context.mounted) return;
  context.read<BookingsViewModel>().clear();
  Navigator.of(context).popUntil((r) => r.isFirst);
  await context.read<AuthViewModel>().signOut();
}
