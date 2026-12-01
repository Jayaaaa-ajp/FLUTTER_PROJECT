import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../view_models/auth_view_model.dart';
import '../../view_models/bookings_view_model.dart';
import '../../view_models/catalog_view_model.dart';
import '../../view_models/help_view_model.dart';
import '../../view_models/notifications_view_model.dart';
import '../../core/ember_tokens.dart';
import '../../core/formatters.dart';
import '../../models/pricing.dart';
import '../booking/booking_flow.dart';
import '../booking/court_details_view.dart';
import '../bookings/booking_details_view.dart';
import '../help/open_play_view.dart';
import '../profile/notifications_view.dart';
import '../states/offline_view.dart';
import '../widgets/customer_ui.dart';
import '../widgets/ember_ui.dart';
import 'shell_view.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final user = context.watch<AuthViewModel>().user;
    final cat = context.watch<CatalogViewModel>();
    final bookings = context.watch<BookingsViewModel>();
    final help = context.watch<HelpViewModel>();
    final unread = context.watch<NotificationsViewModel>().unread;
    final t = context.ember;
    final now = DateTime.now();

    if (cat.courts.isEmpty && cat.loading) return const HomeSkeleton();
    if (cat.courts.isEmpty && cat.error != null) {
      return OfflineView(onRetry: () => refreshAll(context));
    }

    final next = bookings.nextGame;
    final day = cat.dayFor(cat.homeDate);

    return RefreshIndicator(
      color: t.surface.accent,
      onRefresh: () => refreshAll(context),
      child: ListView(
        padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
        children: [
          Row(children: [
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(DateFormat('EEEE, MMMM d').format(now), style: TextStyle(fontSize: 14, color: t.muted)),
                const SizedBox(height: 4),
                Text('${greeting(now)}, ${firstName(user?.name ?? 'player')}',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: t.text)),
              ]),
            ),
            Semantics(
              button: true,
              label: 'Notifications, $unread unread',
              child: ECard(
                radius: 16,
                padding: EdgeInsets.zero,
                onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const NotificationsView())),
                builder: (s) => SizedBox(
                  width: 48,
                  height: 48,
                  child: Badge(
                    isLabelVisible: unread > 0,
                    smallSize: 9,
                    backgroundColor: const Color(0xFFE5383B),
                    alignment: const AlignmentDirectional(0.45, -0.45),
                    child: Center(child: Icon(Icons.notifications_none, color: s.text)),
                  ),
                ),
              ),
            ),
          ]),
          const SizedBox(height: 24),
          if (cat.announcement != null) ...[
            ECard(
              color: (s) => s.dangerSoft,
              borderColor: (s) => s.dangerBorder,
              onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const NotificationsView())),
              builder: (s) => Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Icon(Icons.campaign_outlined, color: s.danger),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(cat.announcement!.title, style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: s.text)),
                    const SizedBox(height: 4),
                    Text(cat.announcement!.message, style: TextStyle(fontSize: 14, height: 1.4, color: s.muted)),
                  ]),
                ),
              ]),
            ),
            const SizedBox(height: 24),
          ],
          if (next != null) ...[
            ECard(
              radius: 20,
              padding: const EdgeInsets.all(20),
              borderColor: (s) => s.accent,
              onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => BookingDetailsView(bookingId: next.id))),
              builder: (s) {
                final days = dateOnly(next.date).difference(dateOnly(now)).inDays;
                return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Row(children: [
                    Text('NEXT GAME', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, letterSpacing: 1, color: s.accent)),
                    const Spacer(),
                    Chip2(next.statusLabel, bg: s.disabled, fg: s.text),
                  ]),
                  const SizedBox(height: 12),
                  Text(next.courtName, style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: s.text)),
                  const SizedBox(height: 8),
                  Wrap(spacing: 16, runSpacing: 4, children: [
                    _Meta(Icons.calendar_today_outlined, shortDate(next.date)),
                    _Meta(Icons.schedule, next.timeText),
                  ]),
                  const SizedBox(height: 16),
                  Divider(height: 1, color: s.border),
                  const SizedBox(height: 16),
                  Row(children: [
                    Expanded(
                      child: Text(
                        days == 0 ? 'Today' : days == 1 ? 'Tomorrow' : 'Starts in $days days',
                        style: TextStyle(fontSize: 14, color: s.muted),
                      ),
                    ),
                    Text('View booking', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: s.accent)),
                    Icon(Icons.chevron_right, size: 18, color: s.accent),
                  ]),
                ]);
              },
            ),
            const SizedBox(height: 24),
          ],
          EButton('Book a court', icon: Icons.add, height: 52, onPressed: cat.courts.isEmpty ? null : () => startBooking(context, cat.courts.first, date: cat.homeDate)),
          const SizedBox(height: 10),
          ECard(
            radius: 14,
            padding: EdgeInsets.zero,
            color: (s) => s.accentSoft,
            borderColor: (s) => s.accentBorder,
            onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const OpenPlayView())),
            builder: (s) => SizedBox(
              height: 48,
              child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                Icon(Icons.groups_outlined, size: 20, color: s.accent),
                const SizedBox(width: 8),
                Flexible(
                  child: Text('Join open play · ${peso(cat.pricing.openPlayPrice)} per head',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: s.text)),
                ),
              ]),
            ),
          ),
          const SizedBox(height: 24),
          ECard(
            padding: EdgeInsets.zero,
            builder: (s) => Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              Container(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
                decoration: BoxDecoration(border: Border(bottom: BorderSide(color: s.border))),
                child: Row(children: [
                  Expanded(
                    child: Text('Walk-in queue · ${help.queue.length} waiting',
                        style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: s.text)),
                  ),
                  Text('First come, first served', style: TextStyle(fontSize: 12, color: s.muted)),
                ]),
              ),
              if (help.queue.isEmpty)
                Padding(
                  padding: const EdgeInsets.all(14),
                  child: Text('No one is waiting right now.', style: TextStyle(fontSize: 13, color: s.muted)),
                ),
              for (var i = 0; i < help.queue.length; i++)
                Container(
                  padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
                  decoration: BoxDecoration(border: Border(bottom: BorderSide(color: s.track))),
                  child: Row(children: [
                    CircleAvatar(
                      radius: 15,
                      backgroundColor: i == 0 ? s.accent : s.track,
                      child: Text('${i + 1}', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: i == 0 ? s.onAccent : s.text)),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text(help.queue[i].shortName, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: s.text)),
                        Text('Arrived ${TimeOfDay.fromDateTime(help.queue[i].arrivedAt).format(context)} · ${hoursLabel(help.queue[i].hours)}',
                            style: TextStyle(fontSize: 12, color: s.muted)),
                      ]),
                    ),
                  ]),
                ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
                child: Text(
                  'No booking? Walk in and ask the front desk to add you. Each person gets the earliest free court that fits their hours.',
                  style: TextStyle(fontSize: 12, height: 1.4, color: s.muted),
                ),
              ),
            ]),
          ),
          const SizedBox(height: 24),
          Row(children: [
            Expanded(child: Text('Open slots', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600, color: t.text))),
            Pill('Today', height: 36, selected: cat.homeDayOffset == 0, onTap: () => cat.setHomeDay(0)),
            const SizedBox(width: 8),
            Pill('Tomorrow', height: 36, selected: cat.homeDayOffset == 1, onTap: () => cat.setHomeDay(1)),
          ]),
          const SizedBox(height: 16),
          for (final c in cat.courts) ...[
            Builder(builder: (_) {
              final open = day?.openHours(c.id, cat.pricing) ?? const <int>[];
              final remaining = day?.remainingHours(cat.pricing) ?? cat.pricing.openHours.length;
              return ECard(
                onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => CourtDetailsView(initialCourt: c))),
                builder: (s) => Row(children: [
                  const CourtArt(height: 56, mini: true),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(c.name, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: s.text)),
                      const SizedBox(height: 4),
                      Text(remaining == 0 ? 'Closed for the day' : '${open.length} of $remaining hours left open',
                          style: TextStyle(fontSize: 14, color: s.muted)),
                    ]),
                  ),
                  Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                    Text('Next open', style: TextStyle(fontSize: 12, color: s.muted)),
                    const SizedBox(height: 4),
                    Text(open.isEmpty ? 'Full' : hourLabel(open.first).replaceFirst(' ', ':00 '),
                        style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: s.accent)),
                  ]),
                ]),
              );
            }),
            const SizedBox(height: 16),
          ],
          FlexGrid(columns: 2, spacing: 12, runSpacing: 12, children: [
            for (var i = 0; i < 4; i++)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                decoration: BoxDecoration(borderRadius: BorderRadius.circular(16), border: Border.all(color: t.border)),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(Pricing.bands[i].label.replaceAll(' AM – 9 AM', ' – 9 AM'),
                      style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: t.accent)),
                  const SizedBox(height: 6),
                  Text.rich(TextSpan(children: [
                    TextSpan(text: peso(cat.pricing.rates[i]), style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: t.text)),
                    TextSpan(text: ' /hr', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: t.muted)),
                  ])),
                ]),
              ),
          ]),
        ],
      ),
    );
  }
}

class _Meta extends StatelessWidget {
  const _Meta(this.icon, this.text);
  final IconData icon;
  final String text;
  @override
  Widget build(BuildContext context) {
    final s = context.ember;
    return Row(mainAxisSize: MainAxisSize.min, children: [
      Icon(icon, size: 16, color: s.muted),
      const SizedBox(width: 6),
      Text(text, style: TextStyle(fontSize: 14, color: s.muted)),
    ]);
  }
}

/// Loading skeleton (design's "Loading" screen state).
class HomeSkeleton extends StatelessWidget {
  const HomeSkeleton({super.key});
  @override
  Widget build(BuildContext context) => ListView(
        physics: const NeverScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
        children: [
          Row(children: [
            const Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Skeleton(width: 140, height: 14),
                SizedBox(height: 10),
                Skeleton(width: 220, height: 22),
              ]),
            ),
            Skeleton(width: 48, height: 48, radius: 16),
          ]),
          const SizedBox(height: 24),
          const Skeleton(height: 170, radius: 20),
          const SizedBox(height: 24),
          const Skeleton(height: 52, radius: 14),
          const SizedBox(height: 24),
          const Skeleton(width: 120, height: 18),
          const SizedBox(height: 16),
          const Skeleton(height: 88, radius: 16),
          const SizedBox(height: 16),
          const Skeleton(height: 88, radius: 16),
        ],
      );
}
