import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../view_models/notifications_view_model.dart';
import '../../core/ember_tokens.dart';
import '../../core/formatters.dart';
import '../../models/app_user.dart';
import '../widgets/customer_ui.dart';
import '../widgets/ember_ui.dart';

/// In-app notifications: payments, reminders, court updates.
class NotificationsView extends StatefulWidget {
  const NotificationsView({super.key});
  @override
  State<NotificationsView> createState() => _NotificationsViewState();
}

class _NotificationsViewState extends State<NotificationsView> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => context.read<NotificationsViewModel>().load());
  }

  @override
  Widget build(BuildContext context) {
    final n = context.watch<NotificationsViewModel>();
    final t = context.ember;
    final list = n.items;

    Widget body;
    if (n.loading && list.isEmpty) {
      body = ListView(padding: const EdgeInsets.all(24), children: [
        for (var i = 0; i < 4; i++) ...[const Skeleton(height: 76, radius: 16), const SizedBox(height: 10)],
      ]);
    } else if (n.error != null && list.isEmpty) {
      body = EmptyBlock(icon: Icons.wifi_off_rounded, title: 'Can\'t load notifications', message: 'Check your internet and try again.',
          action: 'Try again', outline: true, onAction: n.load);
    } else if (list.isEmpty) {
      body = ListView(children: const [
        SizedBox(height: 80),
        EmptyBlock(icon: Icons.notifications_none, title: 'You\'re all caught up', message: 'Payment updates, reminders and court news show up here.'),
      ]);
    } else {
      body = ListView.separated(
        padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
        itemCount: list.length,
        separatorBuilder: (_, _) => const SizedBox(height: 10),
        itemBuilder: (_, i) => _Item(n: list[i]),
      );
    }

    return EPage(
      title: 'Notifications',
      trailing: n.unread > 0
          ? TextButton(onPressed: n.markAllRead, child: Text('Mark all read', style: TextStyle(color: t.accent, fontWeight: FontWeight.w600)))
          : null,
      body: RefreshIndicator(color: t.accent, onRefresh: n.load, child: body),
    );
  }
}

class _Item extends StatelessWidget {
  const _Item({required this.n});
  final AppNotification n;

  IconData get _icon => switch (n.kind) {
        'payment' || 'booking' => Icons.receipt_long_outlined,
        'reminder' => Icons.alarm,
        'refund' => Icons.currency_exchange,
        'announcement' || 'court' => Icons.campaign_outlined,
        'report' => Icons.support_agent,
        'open_play' => Icons.groups_outlined,
        _ => Icons.notifications_none,
      };

  @override
  Widget build(BuildContext context) => ECard(
        color: (s) => n.read ? s.card : s.accentSoft,
        borderColor: (s) => n.read ? s.border : s.accentBorder,
        builder: (s) => Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(color: s.track, shape: BoxShape.circle),
            child: Icon(_icon, size: 20, color: s.accent),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(children: [
                Expanded(child: Text(n.title, style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: s.text))),
                if (!n.read) Container(width: 8, height: 8, decoration: BoxDecoration(color: s.accent, shape: BoxShape.circle)),
              ]),
              const SizedBox(height: 4),
              Text(n.body, style: TextStyle(fontSize: 14, height: 1.4, color: s.text2)),
              const SizedBox(height: 6),
              Text(dateTimeShort(n.createdAt), style: TextStyle(fontSize: 12, color: s.muted)),
            ]),
          ),
        ]),
      );
}
