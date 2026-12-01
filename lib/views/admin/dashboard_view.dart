import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../view_models/admin_view_model.dart';
import '../../view_models/auth_view_model.dart';
import '../../core/ember_tokens.dart';
import '../../core/formatters.dart';
import '../../models/admin.dart';
import 'admin_booking_detail_view.dart';
import 'admin_shell.dart';
import '../widgets/ember_ui.dart';
import 'announce_view.dart';
import 'block_time_view.dart';
import 'prices_view.dart';
import 'refunds_view.dart';
import 'reports_view.dart';
import 'summary_view.dart';
import 'walk_in_view.dart';

class DashboardView extends StatefulWidget {
  const DashboardView({super.key});
  @override
  State<DashboardView> createState() => _DashboardViewState();
}

class _DashboardViewState extends State<DashboardView> {
  String _balMsg = '';

  @override
  Widget build(BuildContext context) {
    final a = context.watch<AdminViewModel>();
    final user = context.watch<AuthViewModel>().user;
    final t = context.ember;
    final day = a.today;

    if (day == null) {
      return Center(
        child: a.error != null
            ? Padding(
                padding: const EdgeInsets.all(24),
                child: Column(mainAxisSize: MainAxisSize.min, children: [
                  Text(a.error!, textAlign: TextAlign.center, style: TextStyle(color: t.text)),
                  const SizedBox(height: 16),
                  EButton('Try again', expand: false, onPressed: a.loadAll),
                ]),
              )
            : CircularProgressIndicator(color: t.accent),
      );
    }

    final now = DateTime.now();
    final cap = a.capacityPerDay == 0 ? 32 : a.capacityPerDay;
    final occ = day.hoursBooked / cap;
    final plans = a.todayQueuePlans;
    final upcoming = day.bookings
        .where((b) => b.isLive(now) && DateTime(day.date.year, day.date.month, day.date.day, b.startHour + b.hours).isAfter(now))
        .toList()
      ..sort((x, y) => x.startHour.compareTo(y.startHour));
    final balances = day.balancesDue;
    final balTotal = balances.fold<int>(0, (s, b) => s + b.balance);

    return RefreshIndicator(
      color: t.surface.accent,
      onRefresh: a.loadAll,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
        children: [
          Row(children: [
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(children: [
                  const AdminTag(),
                  const SizedBox(width: 8),
                  Text(DateFormat('EEE, MMM d').format(now), style: TextStyle(fontSize: 14, color: t.muted)),
                ]),
                const SizedBox(height: 6),
                Text('Ember Pickleball', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: t.text)),
              ]),
            ),
            Semantics(
              button: true,
              label: 'Owner menu',
              child: InkWell(
                customBorder: const CircleBorder(),
                onTap: () => a.go(AdminTab.more),
                child: CircleAvatar(
                  radius: 24,
                  backgroundColor: t.accent,
                  child: Text(initials(user?.name ?? 'Owner'),
                      style: TextStyle(color: t.onAccent, fontWeight: FontWeight.w700, fontSize: 16)),
                ),
              ),
            ),
          ]),
          const SizedBox(height: 24),
          // ---- KPI grid ----
          Row(children: [
            Expanded(
              child: _Kpi(
                label: 'Court revenue today',
                value: peso(day.revenue),
                link: 'View report',
                onTap: () => openAdmin(context, const SummaryView()),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _Kpi(
                label: 'Hours booked today',
                value: '${day.hoursBooked}',
                suffix: ' / $cap',
                link: 'Open schedule',
                onTap: () => a.go(AdminTab.schedule),
              ),
            ),
          ]),
          const SizedBox(height: 12),
          ECard(
            onTap: () => a.go(AdminTab.schedule),
            builder: (s) => Column(children: [
              Row(children: [
                Expanded(child: Text('Courts used today', style: TextStyle(fontSize: 13, color: s.muted))),
                Text('${(occ * 100).round()}%', style: TextStyle(fontWeight: FontWeight.w600, color: s.text)),
              ]),
              const SizedBox(height: 12),
              Bar(value: occ),
              const SizedBox(height: 8),
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                for (final c in a.courts)
                  Flexible(
                    child: Text('${c.name} · ${day.hoursFor(c.id)} hrs',
                        maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(fontSize: 12, color: s.muted2)),
                  ),
              ]),
            ]),
          ),
          const SizedBox(height: 12),
          Row(children: [
            Expanded(
              child: ECard(
                color: (s) => s.accentSoft,
                borderColor: (s) => s.accentBorder,
                onTap: () {
                  a.setFilter(BookingFilter.receipts);
                  a.go(AdminTab.bookings);
                },
                builder: (s) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('Payments to approve', style: TextStyle(fontSize: 13, color: s.accentStrong)),
                  const SizedBox(height: 6),
                  Text('${a.receiptsToCheck}',
                      style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700, color: s.accent)),
                  const SizedBox(height: 4),
                  Text('50% down payments', style: TextStyle(fontSize: 11, color: s.muted)),
                ]),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _Kpi(
                label: 'Summary reports',
                value: 'Week',
                link: 'Revenue, hours, players',
                onTap: () => openAdmin(context, const SummaryView()),
              ),
            ),
          ]),
          const SizedBox(height: 24),
          // ---- Walk-in queue ----
          ECard(
            padding: EdgeInsets.zero,
            builder: (s) => Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              Container(
                padding: const EdgeInsets.fromLTRB(16, 12, 8, 12),
                decoration: BoxDecoration(border: Border(bottom: BorderSide(color: s.border))),
                child: Row(children: [
                  Expanded(
                    child: Text('Walk-in queue · ${day.queue.length} waiting',
                        style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: s.text)),
                  ),
                  TextButton(
                    onPressed: () => openAdmin(context, const WalkInView()),
                    child: Text('Manage', style: TextStyle(color: s.accent, fontWeight: FontWeight.w600)),
                  ),
                ]),
              ),
              if (day.queue.isEmpty)
                Padding(
                  padding: const EdgeInsets.all(14),
                  child: Text('No one is waiting right now.', style: TextStyle(fontSize: 13, color: s.muted)),
                ),
              for (var i = 0; i < day.queue.length; i++)
                _QueueRow(pos: i + 1, q: day.queue[i], plan: plans[day.queue[i].id], courtName: a.courtName),
            ]),
          ),
          const SizedBox(height: 24),
          // ---- Pending balances ----
          ECard(
            padding: EdgeInsets.zero,
            builder: (s) => Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(border: Border(bottom: BorderSide(color: s.border))),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('Pending balances today · ${peso(balTotal)}',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: s.text)),
                  const SizedBox(height: 2),
                  Text('Paid 50% online. Collect the rest in person.', style: TextStyle(fontSize: 12, color: s.muted)),
                ]),
              ),
              if (balances.isEmpty)
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text('Everyone today is fully paid.', style: TextStyle(fontSize: 14, color: s.muted)),
                ),
              for (final b in balances)
                Container(
                  padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
                  decoration: BoxDecoration(border: Border(bottom: BorderSide(color: s.track))),
                  child: Row(children: [
                    Expanded(
                      child: InkWell(
                        onTap: () => openAdmin(context, AdminBookingDetailView(bookingId: b.id)),
                        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Text(b.playerName, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: s.text)),
                          const SizedBox(height: 2),
                          Text('${b.code} · ${a.courtName(b.courtId)} · ${hourLabel(b.startHour)}',
                              style: TextStyle(fontSize: 12, color: s.muted)),
                        ]),
                      ),
                    ),
                    Text(peso(b.balance), style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: s.accent)),
                    const SizedBox(width: 10),
                    EButton('Paid', expand: false, height: 36, fontSize: 12, onPressed: () async {
                      final err = await a.markBalancePaid(b.id, b.total);
                      if (!context.mounted) return;
                      setState(() => _balMsg = err ?? '${b.playerName} is now fully paid.');
                    }),
                  ]),
                ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
                child: Text(_balMsg, style: TextStyle(fontSize: 12, color: s.accent)),
              ),
            ]),
          ),
          // ---- Needs your action ----
          if (a.waitingRefunds.isNotEmpty || a.openReports.isNotEmpty) ...[
            const SizedBox(height: 24),
            const H2('Needs your action', size: 16),
            const SizedBox(height: 12),
            if (a.waitingRefunds.isNotEmpty)
              _Alert(
                '${a.waitingRefunds.length} refund request${a.waitingRefunds.length == 1 ? '' : 's'} waiting · ${peso(a.waitingRefundTotal)}',
                () => openAdmin(context, const RefundsView()),
              ),
            if (a.waitingRefunds.isNotEmpty && a.openReports.isNotEmpty) const SizedBox(height: 8),
            if (a.openReports.isNotEmpty)
              _Alert(
                '${a.openReports.length} open customer report${a.openReports.length == 1 ? '' : 's'}',
                () => openAdmin(context, const ReportsView()),
              ),
          ],
          const SizedBox(height: 24),
          Row(children: [
            const Expanded(child: H2('Coming up today', size: 16)),
            TextButton(
              onPressed: () => a.go(AdminTab.schedule),
              child: Text('Full schedule', style: TextStyle(color: t.accent, fontWeight: FontWeight.w600, fontSize: 14)),
            ),
          ]),
          const SizedBox(height: 4),
          ECard(
            padding: EdgeInsets.zero,
            builder: (s) => upcoming.isEmpty
                ? Padding(
                    padding: const EdgeInsets.all(16),
                    child: Text('No more games today.', style: TextStyle(color: s.muted)),
                  )
                : Column(children: [
                    for (final b in upcoming.take(6)) _UpcomingRow(b, courtName: a.courtName(b.courtId), last: b == upcoming.take(6).last),
                  ]),
          ),
          const SizedBox(height: 24),
          const H2('Quick actions', size: 16),
          const SizedBox(height: 12),
          Row(children: [
            _Quick(Icons.person_add_alt_1_outlined, 'Walk-in', () => openAdmin(context, const WalkInView()), highlight: true),
            const SizedBox(width: 8),
            _Quick(Icons.block, 'Block time', () => openAdmin(context, const BlockTimeView())),
            const SizedBox(width: 8),
            _Quick(Icons.sell_outlined, 'Prices', () => openAdmin(context, const PricesView())),
            const SizedBox(width: 8),
            _Quick(Icons.campaign_outlined, 'Announce', () => openAdmin(context, const AnnounceView())),
          ]),
        ],
      ),
    );
  }
}

class _Kpi extends StatelessWidget {
  const _Kpi({required this.label, required this.value, this.suffix = '', required this.link, required this.onTap});
  final String label;
  final String value;
  final String suffix;
  final String link;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => ECard(
        onTap: onTap,
        builder: (s) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(label, style: TextStyle(fontSize: 13, color: s.muted)),
          const SizedBox(height: 6),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text.rich(TextSpan(children: [
              TextSpan(text: value, style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700, color: s.text)),
              TextSpan(text: suffix, style: TextStyle(fontSize: 14, color: s.muted, fontWeight: FontWeight.w500)),
            ])),
          ),
          const SizedBox(height: 4),
          Text(link, style: TextStyle(fontSize: 11, color: s.accent)),
        ]),
      );
}

class _QueueRow extends StatelessWidget {
  const _QueueRow({required this.pos, required this.q, required this.plan, required this.courtName});
  final int pos;
  final QueuedPlayer q;
  final QueuePlan? plan;
  final String Function(String) courtName;

  @override
  Widget build(BuildContext context) {
    final s = context.ember;
    final first = pos == 1;
    final arrived = TimeOfDay.fromDateTime(q.arrivedAt).format(context);
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
      decoration: BoxDecoration(border: Border(bottom: BorderSide(color: s.track))),
      child: Row(children: [
        CircleAvatar(
          radius: 15,
          backgroundColor: first ? s.accent : s.track,
          child: Text('$pos', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: first ? s.onAccent : s.text)),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(q.name, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: s.text)),
            Text('Arrived $arrived · ${hoursLabel(q.hours)}', style: TextStyle(fontSize: 12, color: s.muted)),
          ]),
        ),
        Flexible(
          child: Text(
            plan == null
                ? 'Waiting for a free court'
                : '${hourLabel(plan!.startHour)} – ${hourLabel(plan!.startHour + plan!.hours)} · ${courtName(plan!.courtId)}',
            textAlign: TextAlign.right,
            style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: s.accent),
          ),
        ),
      ]),
    );
  }
}

class _Alert extends StatelessWidget {
  const _Alert(this.text, this.onTap);
  final String text;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => ECard(
        radius: 14,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        color: (s) => s.dangerSoft,
        borderColor: (s) => s.dangerBorder,
        onTap: onTap,
        builder: (s) => Row(children: [
          Icon(Icons.error_outline, size: 20, color: s.danger),
          const SizedBox(width: 12),
          Expanded(child: Text(text, style: TextStyle(fontSize: 14, height: 1.4, color: s.text))),
          Icon(Icons.chevron_right, size: 18, color: s.muted),
        ]),
      );
}

class _UpcomingRow extends StatelessWidget {
  const _UpcomingRow(this.b, {required this.courtName, required this.last});
  final AdminSlotBooking b;
  final String courtName;
  final bool last;

  @override
  Widget build(BuildContext context) {
    final s = context.ember;
    final now = DateTime.now();
    final playing = !b.isHolding && b.covers(now.hour);
    final (label, bg, fg) = b.isHolding
        ? ('On hold', s.accentSoft, s.accent)
        : playing
            ? ('Now', s.primary, s.onPrimary)
            : b.isCheckedIn
                ? ('Checked in', s.okSoft, s.ok)
                : b.hasBalance
                    ? ('50% paid', s.accentSoft, s.accentStrong)
                    : ('Paid', s.track, s.text);
    return InkWell(
      onTap: b.isHolding ? null : () => openAdmin(context, AdminBookingDetailView(bookingId: b.id)),
      child: Container(
        constraints: const BoxConstraints(minHeight: 60),
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(border: last ? null : Border(bottom: BorderSide(color: s.border))),
        child: Row(children: [
          SizedBox(
            width: 64,
            child: Text(hourLabel(b.startHour), style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: s.text)),
          ),
          Expanded(
            child: Column(mainAxisAlignment: MainAxisAlignment.center, crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(b.isHolding ? 'Someone is paying now' : b.playerName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: s.text)),
              const SizedBox(height: 2),
              Text('$courtName${b.isWalkIn ? ' · Walk-in' : ''}', style: TextStyle(fontSize: 12, color: s.muted)),
            ]),
          ),
          Chip2(label, bg: bg, fg: fg),
        ]),
      ),
    );
  }
}

class _Quick extends StatelessWidget {
  const _Quick(this.icon, this.label, this.onTap, {this.highlight = false});
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool highlight;

  @override
  Widget build(BuildContext context) {
    final t = context.ember;
    return Expanded(
      child: Material(
        color: highlight ? t.accentSoft : Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
          side: BorderSide(color: highlight ? t.accentBorder : t.border),
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(14),
          onTap: onTap,
          child: SizedBox(
            height: 88,
            child: OnSurfaceIf(
              enabled: highlight,
              child: Builder(builder: (context) {
                final c = context.ember;
                return Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                  Icon(icon, size: 22, color: c.accent),
                  const SizedBox(height: 8),
                  Text(label, textAlign: TextAlign.center, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: c.text)),
                ]);
              }),
            ),
          ),
        ),
      ),
    );
  }
}

/// Wraps in [OnSurface] only when [enabled] (cream background on the court).
class OnSurfaceIf extends StatelessWidget {
  const OnSurfaceIf({super.key, required this.enabled, required this.child});
  final bool enabled;
  final Widget child;
  @override
  Widget build(BuildContext context) => enabled ? OnSurface(child: child) : child;
}
