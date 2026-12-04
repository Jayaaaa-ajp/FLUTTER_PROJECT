import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../view_models/admin_view_model.dart';
import '../../view_models/admin_lock_view_model.dart';
import '../../view_models/auth_view_model.dart';
import '../../core/ember_tokens.dart';
import '../../core/formatters.dart';
import 'admin_shell.dart';
import '../widgets/ember_ui.dart';
import 'announce_view.dart';
import 'block_time_view.dart';
import 'open_play_view.dart';
import 'prices_view.dart';
import 'refunds_view.dart';
import 'reports_view.dart';
import 'summary_view.dart';
import 'walk_in_view.dart';

class MoreView extends StatelessWidget {
  const MoreView({super.key, required this.onChangePin});
  final VoidCallback onChangePin;

  @override
  Widget build(BuildContext context) {
    final a = context.watch<AdminViewModel>();
    final auth = context.watch<AuthViewModel>();
    final lock = context.read<AdminLockViewModel>();
    final t = context.ember;
    final email = auth.user?.email ?? '';
    final masked = email.contains('@') && email.indexOf('@') > 2
        ? '${email[0]}•••${email[email.indexOf('@') - 1]}${email.substring(email.indexOf('@'))}'
        : email;

    final manage = [
      (Icons.block, 'Block time', () => openAdmin(context, const BlockTimeView()), 0),
      (Icons.sell_outlined, 'Courts and prices', () => openAdmin(context, const PricesView()), 0),
      (Icons.receipt_long_outlined, 'Refund requests', () => openAdmin(context, const RefundsView()), a.waitingRefunds.length),
      (Icons.warning_amber_rounded, 'Customer reports', () => openAdmin(context, const ReportsView()), a.openReports.length),
      (Icons.campaign_outlined, 'Send announcement', () => openAdmin(context, const AnnounceView()), 0),
      (Icons.bar_chart, 'Summary reports', () => openAdmin(context, const SummaryView()), 0),
      (Icons.groups_outlined, 'Open play', () => openAdmin(context, const OpenPlayView()), 0),
      (Icons.person_add_alt_1_outlined, 'Walk-in and queue', () => openAdmin(context, const WalkInView()), a.today?.queue.length ?? 0),
    ];

    return ListView(
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
      children: [
        Row(children: [
          CircleAvatar(
            radius: 28,
            backgroundColor: t.accent,
            child: Text(initials(auth.user?.name ?? 'Owner'),
                style: TextStyle(color: t.onAccent, fontWeight: FontWeight.w700, fontSize: 18)),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(auth.user?.name ?? 'Pickleball App owner', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: t.text)),
              const SizedBox(height: 2),
              Text('$masked · this phone', style: TextStyle(fontSize: 13, color: t.muted)),
            ]),
          ),
        ]),
        const SizedBox(height: 24),
        const Caps('Manage'),
        ECard(
          padding: EdgeInsets.zero,
          child: Column(children: [
            for (var i = 0; i < manage.length; i++)
              MenuRow(
                icon: manage[i].$1,
                label: manage[i].$2,
                onTap: manage[i].$3,
                badge: manage[i].$4,
                last: i == manage.length - 1,
              ),
          ]),
        ),
        const SizedBox(height: 24),
        const Caps('Security'),
        ECard(
          padding: EdgeInsets.zero,
          builder: (s) => Column(children: [
            MenuRow(icon: Icons.lock_outline, label: 'Change admin PIN', onTap: onChangePin),
            Container(
              constraints: const BoxConstraints(minHeight: 56),
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(children: [
                Expanded(child: Text('Auto-lock after', style: TextStyle(fontSize: 14, color: s.muted))),
                Text('5 min idle', style: TextStyle(fontSize: 14, color: s.text)),
              ]),
            ),
          ]),
        ),
        const SizedBox(height: 24),
        const ThemeToggle(wide: true),
        const SizedBox(height: 8),
        EButton('Lock admin', icon: Icons.lock_outline, height: 52, onPressed: lock.lock),
        const SizedBox(height: 8),
        EButton('Go to customer app', kind: BtnKind.outline, height: 48, fontSize: 14, onPressed: () {
          lock.lock();
          auth.openPlayerApp();
        }),
        EButton('Log out', kind: BtnKind.dangerGhost, height: 44, fontSize: 13, onPressed: () async {
          lock.detach();
          await auth.signOut();
        }),
      ],
    );
  }
}
