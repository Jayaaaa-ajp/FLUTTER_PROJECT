import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../view_models/admin_view_model.dart';
import '../../core/ember_tokens.dart';
import '../../core/formatters.dart';
import '../../models/admin.dart';
import '../../models/hour_pick.dart';
import '../widgets/ember_ui.dart';

/// Walk-in booking + first-come-first-served waiting queue (today only).
class WalkInView extends StatefulWidget {
  const WalkInView({super.key});
  @override
  State<WalkInView> createState() => _WalkInViewState();
}

class _WalkInViewState extends State<WalkInView> {
  final _name = TextEditingController();
  final _phone = TextEditingController();
  String? _courtId;
  /// Picked hours: tap a start, then the next hours (up to 3).
  HourPick _pick = HourPick.empty;
  int? get _start => _pick.start;
  int get _hours => _pick.hours;
  int _pay = 0;
  bool _busy = false;
  String _msg = '';

  static const _payNames = ['Cash', 'GCash', 'Bank'];

  @override
  void initState() {
    super.initState();
    final a = context.read<AdminViewModel>();
    if (a.courts.isNotEmpty) _courtId = a.courts.first.id;
    _name.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _name.dispose();
    _phone.dispose();
    super.dispose();
  }

  Future<void> _save(AdminViewModel a) async {
    final name = _name.text.trim();
    final st = _start!;
    setState(() => _busy = true);
    final err = await a.walkIn(
      courtId: _courtId!,
      startHour: st,
      hours: _hours,
      name: name,
      phone: _phone.text,
      payMethod: _payNames[_pay].toLowerCase(),
    );
    if (!mounted) return;
    setState(() {
      _busy = false;
      if (err == null) {
        _msg = 'Saved. ${hourLabel(st)} – ${hourLabel(st + _hours)} on ${a.courtName(_courtId!)} is now locked.';
        _name.clear();
        _phone.clear();
        _pick = HourPick.empty;
      } else {
        _msg = err;
      }
    });
  }

  Future<void> _enqueue(AdminViewModel a) async {
    final name = _name.text.trim();
    setState(() => _busy = true);
    final err = await a.queueAdd(name, _phone.text, _hours);
    if (!mounted) return;
    setState(() {
      _busy = false;
      _msg = err ?? '$name added to the queue as #${a.today?.queue.length ?? 1}.';
      if (err == null) {
        _name.clear();
        _phone.clear();
        _pick = HourPick.empty;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final a = context.watch<AdminViewModel>();
    final t = context.ember;
    final day = a.today;
    final p = a.pricing;
    final plans = a.todayQueuePlans;
    final now = DateTime.now();

    bool queued(String courtId, int h) {
      for (final plan in plans.values) {
        if (plan != null && plan.courtId == courtId && h >= plan.startHour && h < plan.startHour + plan.hours) return true;
      }
      return false;
    }

    final maxHours = p.maxHours.clamp(1, 3);
    // Only times the court is open, and only hours still ahead today.
    final firstHour = now.hour + 1 > p.openHour ? now.hour + 1 : p.openHour;
    final startHours = [for (var h = firstHour; h < p.closeHour; h++) h];

    bool hourFreeOn(String courtId, int h) =>
        day != null && h >= firstHour && h < p.closeHour && day.isFree(courtId, h, now: now) && !queued(courtId, h);
    bool hourFree(int h) => _courtId != null && hourFreeOn(_courtId!, h);

    final st = _start != null && [for (var i = 0; i < _hours; i++) _start! + i].every(hourFree) ? _start : null;
    final cost = st == null ? 0 : p.courtTotal(st, _hours);
    final nameOk = _name.text.trim().length > 1;
    final canSave = nameOk && st != null && !_busy;
    final noSlots = !startHours.any(hourFree);

    return EPage(
      title: 'Walk-in booking',
      trailing: Text('Today · ${DateFormat('EEE, MMM d').format(now)}', style: TextStyle(fontSize: 13, color: t.muted)),
      body: day == null
          ? Center(child: CircularProgressIndicator(color: t.accent))
          : RefreshIndicator(
              color: t.surface.accent,
              onRefresh: a.loadAll,
              child: ListView(
                padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
                children: [
                  const InfoBanner(
                    'For players who come to the court without booking. Only free hours are shown. Hours saved for people '
                    'in the queue show as Queued, so no one can skip the line. Saving locks the hours, so online customers '
                    'can no longer book them.',
                  ),
                  const SizedBox(height: 20),
                  EField(controller: _name, label: 'Player name', hint: 'Example: Juan Dela Cruz'),
                  const SizedBox(height: 10),
                  EField(controller: _phone, label: 'Mobile number (optional)', hint: '09XX XXX XXXX', keyboard: TextInputType.phone, maxLength: 11),
                  const SizedBox(height: 20),
                  const H2('Court', size: 14),
                  const SizedBox(height: 10),
                  Row(children: [
                    for (final c in a.courts) ...[
                      Pill(c.name, expand: true, radius: 12, height: 48, fontSize: 15, selected: _courtId == c.id,
                          onTap: () => setState(() {
                                _courtId = c.id;
                                final s0 = _pick.start;
                                if (s0 != null && ![for (var i = 0; i < _hours; i++) s0 + i].every((x) => hourFreeOn(c.id, x))) {
                                  _pick = HourPick.empty;
                                  _msg = 'Those hours are not free on ${c.name}. Pick again.';
                                }
                              })),
                      if (c != a.courts.last) const SizedBox(width: 8),
                    ],
                  ]),
                  const SizedBox(height: 20),
                  Row(children: [
                    const Expanded(child: H2('Pick the hours', size: 14)),
                    Text('Open ${hourLabel(p.openHour)} – ${hourLabel(p.closeHour)}', style: TextStyle(fontSize: 12, color: t.muted)),
                  ]),
                  const SizedBox(height: 4),
                  Text('Tap a start time, then tap the next hours to play longer. Up to $maxHours hours.',
                      style: TextStyle(fontSize: 13, height: 1.4, color: t.muted)),
                  const SizedBox(height: 10),
                  if (startHours.isEmpty)
                    Text('The courts close at ${hourLabel(p.closeHour)}. No more start times today.',
                        style: TextStyle(fontSize: 13, color: t.muted))
                  else
                    FlexGrid(
                      columns: 4,
                      children: [
                        for (final h in startHours)
                          Builder(builder: (_) {
                            final free = hourFree(h);
                            final picked = st != null && _pick.contains(h);
                            final sub = picked
                                ? (h == st ? 'Start' : 'Included')
                                : free
                                    ? '${peso(p.rateFor(h))}/hr'
                                    : (day.isFree(_courtId ?? '', h, now: now) ? 'Queued' : 'Booked');
                            return Pill(
                              hourLabel(h),
                              radius: 12,
                              height: 52,
                              fontSize: 14,
                              sub: sub,
                              selected: picked,
                              disabled: !free && !picked,
                              onTap: () {
                                final r = _pick.tap(h, isFree: hourFree, maxHours: maxHours);
                                setState(() {
                                  _pick = r.pick;
                                  _msg = r.error ?? '';
                                });
                              },
                            );
                          }),
                      ],
                    ),
                  if (noSlots && startHours.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: Text('No free time left today on this court. Try the other court or add them to the queue.',
                          style: TextStyle(fontSize: 13, color: t.danger)),
                    ),
                  const SizedBox(height: 12),
                  _TotalHours(start: st, hours: st == null ? 0 : _hours, maxHours: maxHours),
                  const SizedBox(height: 20),
                  const H2('Paid at the counter with', size: 14),
                  const SizedBox(height: 10),
                  Row(children: [
                    for (var i = 0; i < _payNames.length; i++) ...[
                      Pill(_payNames[i], expand: true, radius: 12, height: 48, fontSize: 14, selected: _pay == i,
                          onTap: () => setState(() => _pay = i)),
                      if (i < _payNames.length - 1) const SizedBox(width: 8),
                    ],
                  ]),
                  const SizedBox(height: 20),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(borderRadius: BorderRadius.circular(16), border: Border.all(color: t.border)),
                    child: Column(children: [
                      Row(children: [
                        Expanded(
                          child: Text(
                            st == null ? 'Pick the hours' : '${a.courtName(_courtId!)} · ${hourLabel(st)} – ${hourLabel(st + _hours)}',
                            style: TextStyle(fontSize: 15, color: t.muted),
                          ),
                        ),
                        Text(peso(cost), style: TextStyle(fontSize: 15, color: t.text)),
                      ]),
                      Divider(height: 20, color: t.border),
                      Row(children: [
                        Expanded(child: Text('Collect now · full', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700, color: t.text))),
                        Text(peso(cost), style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700, color: t.accent)),
                      ]),
                    ]),
                  ),
                  const SizedBox(height: 20),
                  _QueueSection(day: day, plans: plans, payMethod: _payNames[_pay].toLowerCase(), onMsg: (m) => setState(() => _msg = m)),
                  const SizedBox(height: 20),
                  Caps('Today\'s walk-ins · ${day.walkIns.length}', bottom: 10),
                  if (day.walkIns.isEmpty)
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(borderRadius: BorderRadius.circular(14), border: Border.all(color: t.border)),
                      child: Text('No walk-ins yet today.', style: TextStyle(fontSize: 14, color: t.muted)),
                    )
                  else
                    for (final w in day.walkIns)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: ECard(
                          radius: 14,
                          padding: const EdgeInsets.fromLTRB(14, 12, 10, 12),
                          builder: (s) => Row(children: [
                            Expanded(
                              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                                Text(w.playerName, style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: s.text)),
                                const SizedBox(height: 2),
                                Text(
                                  '${a.courtName(w.courtId)} · ${hourLabel(w.startHour)} – ${hourLabel(w.startHour + w.hours)} · '
                                  '${peso(w.total)} ${(w.payMethod ?? '').isEmpty ? '' : w.payMethod![0].toUpperCase() + w.payMethod!.substring(1)}',
                                  style: TextStyle(fontSize: 13, color: s.muted),
                                ),
                              ]),
                            ),
                            EButton('Remove', kind: BtnKind.dangerGhost, expand: false, height: 40, fontSize: 13, onPressed: () async {
                              final ok = await confirmDialog(context,
                                  title: 'Remove this walk-in?',
                                  message: 'The hours open again for online customers. Refund any cash at the desk.',
                                  confirm: 'Remove',
                                  danger: true);
                              if (!ok) return;
                              final err = await a.cancelWalkIn(w.id);
                              if (mounted) setState(() => _msg = err ?? 'Walk-in removed. The hours are open again.');
                            }),
                          ]),
                        ),
                      ),
                ],
              ),
            ),
      bottom: Column(mainAxisSize: MainAxisSize.min, children: [
        Builder(builder: (c) => SizedBox(
              height: 22,
              child: Text(_msg, maxLines: 1, overflow: TextOverflow.ellipsis, textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 13, color: c.ember.accent)),
            )),
        const SizedBox(height: 4),
        EButton('Save · lock court now', icon: Icons.lock_outline, height: 52, busy: _busy, onPressed: canSave ? () => _save(a) : null),
        const SizedBox(height: 8),
        EButton('Add to waiting queue',
            kind: BtnKind.accentOutline, icon: Icons.format_list_bulleted, height: 48, fontSize: 15,
            onPressed: nameOk && !_busy ? () => _enqueue(a) : null),
      ]),
    );
  }
}

/// "Total hours: 2 hours · 6–8 AM" with a 2 / 3 meter.
class _TotalHours extends StatelessWidget {
  const _TotalHours({required this.start, required this.hours, required this.maxHours});
  final int? start;
  final int hours;
  final int maxHours;

  @override
  Widget build(BuildContext context) {
    return ECard(
      radius: 14,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      builder: (s) => Row(children: [
        Icon(Icons.schedule, size: 22, color: s.accent),
        const SizedBox(width: 12),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('Total hours', style: TextStyle(fontSize: 13, color: s.muted)),
            const SizedBox(height: 2),
            Text(
              hours == 0 ? 'No hours picked yet' : '${hoursLabel(hours)} · ${timeRange(start!, hours)}',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: s.text),
            ),
          ]),
        ),
        const SizedBox(width: 12),
        Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
          Text('$hours / $maxHours', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: hours > 0 ? s.accent : s.muted)),
          const SizedBox(height: 6),
          Row(children: [
            for (var i = 0; i < maxHours; i++)
              Container(
                width: 14,
                height: 6,
                margin: EdgeInsets.only(left: i == 0 ? 0 : 4),
                decoration: BoxDecoration(color: i < hours ? s.accent : s.track, borderRadius: BorderRadius.circular(3)),
              ),
          ]),
        ]),
      ]),
    );
  }
}

class _QueueSection extends StatelessWidget {
  const _QueueSection({required this.day, required this.plans, required this.payMethod, required this.onMsg});
  final AdminDaySchedule day;
  final Map<String, QueuePlan?> plans;
  final String payMethod;
  final ValueChanged<String> onMsg;

  @override
  Widget build(BuildContext context) {
    final a = context.read<AdminViewModel>();
    return ECard(
      color: (s) => s.accentSoft3,
      borderColor: (s) => s.accentBorder,
      builder: (s) => Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Row(children: [
          Icon(Icons.format_list_bulleted, size: 20, color: s.accent),
          const SizedBox(width: 10),
          Expanded(child: Text('Waiting queue · ${day.queue.length}', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: s.text))),
          Text('First come, first served', style: TextStyle(fontSize: 12, color: s.muted)),
        ]),
        const SizedBox(height: 10),
        Text('Courts full or the player wants a later time? Add them to the queue. In arrival order, each player gets the '
            'earliest free time on either court that fits their hours.',
            style: TextStyle(fontSize: 13, height: 1.45, color: s.muted)),
        const SizedBox(height: 10),
        if (day.queue.isEmpty)
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(12), border: Border.all(color: s.border)),
            child: Text('No one is waiting.', style: TextStyle(fontSize: 14, color: s.muted)),
          ),
        for (var i = 0; i < day.queue.length; i++)
          Builder(builder: (_) {
            final q = day.queue[i];
            final plan = plans[q.id];
            final first = i == 0;
            return Container(
              margin: const EdgeInsets.only(bottom: 8),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: s.card,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: first ? s.accentBorder : s.border),
              ),
              child: Row(children: [
                CircleAvatar(
                  radius: 18,
                  backgroundColor: first ? s.accent : s.track,
                  child: Text('#${i + 1}', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: first ? s.onAccent : s.text)),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(q.name, style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: s.text)),
                    const SizedBox(height: 2),
                    Text('Arrived ${TimeOfDay.fromDateTime(q.arrivedAt).format(context)} · wants ${hoursLabel(q.hours)}',
                        style: TextStyle(fontSize: 12, color: s.muted)),
                    const SizedBox(height: 2),
                    Text(
                      plan == null
                          ? 'No free time left today'
                          : 'Plays ${hourLabel(plan.startHour)} – ${hourLabel(plan.startHour + plan.hours)} · '
                              '${a.courtName(plan.courtId)} · ${peso(a.pricing.courtTotal(plan.startHour, plan.hours))}',
                      style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: plan == null ? s.danger : s.accent),
                    ),
                  ]),
                ),
                Column(children: [
                  EButton('Serve', expand: false, height: 36, fontSize: 13,
                      onPressed: plan == null
                          ? null
                          : () async {
                              final err = await a.serveQueued(q, plan, payMethod);
                              onMsg(err ??
                                  '${q.name} is booked: ${hourLabel(plan.startHour)} – ${hourLabel(plan.startHour + plan.hours)} on ${a.courtName(plan.courtId)}.');
                            }),
                  TextButton(
                    onPressed: () async {
                      final err = await a.queueRemove(q.id);
                      onMsg(err ?? '${q.name} removed from the queue.');
                    },
                    child: Text('Remove', style: TextStyle(fontSize: 12, color: s.danger, fontWeight: FontWeight.w600)),
                  ),
                ]),
              ]),
            );
          }),
      ]),
    );
  }
}
