import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../view_models/booking_flow_view_model.dart';
import '../../core/ember_tokens.dart';
import '../../core/formatters.dart';
import '../../models/availability.dart';
import '../widgets/ember_ui.dart';
import 'booking_flow.dart';
import 'court_details_view.dart' show CourtTabs;
import 'review_view.dart';

/// Step 1 of 3 — court, date, length, start time.
class SelectSlotView extends StatelessWidget {
  const SelectSlotView({super.key});

  Future<void> _continue(BuildContext context) async {
    final flow = context.read<BookingFlowViewModel>();
    final ok = await flow.holdSlot();
    if (!context.mounted) return;
    if (ok) {
      await pushFlowStep(context, const ReviewView());
      if (!flow.paid) await flow.releaseHold();
    } else {
      toast(context, flow.error);
    }
  }

  Future<void> _warn(BuildContext context, Slot slot) async {
    final flow = context.read<BookingFlowViewModel>();
    final sug = flow.suggestionsFor(slot.hour);
    int blocker = slot.hour;
    while (blocker < slot.hour + flow.hours && flow.slots.any((s) => s.hour == blocker) &&
        flow.day!.slotsFor(courtId: flow.court.id, hours: 1, pricing: flow.pricing).firstWhere((s) => s.hour == blocker).isOpen) {
      blocker++;
    }
    final reason = slot.state == SlotState.tooLate || blocker >= flow.pricing.closeHour
        ? 'the court closes at ${hourLabel(flow.pricing.closeHour)}'
        : '${hourLabel(blocker)} is already taken';
    await showEmberSheet<void>(context, (ctx) {
      final s = ctx.ember;
      final options = <(String, int, int)>[
        if (sug.shorter != null) (timeRange(slot.hour, sug.shorter!), slot.hour, sug.shorter!),
        for (final h in sug.nearby) (timeRange(h, flow.hours), h, flow.hours),
      ];
      return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Icon(Icons.warning_amber_rounded, color: s.accent),
          const SizedBox(width: 12),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('The next hour is already booked', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700, color: s.text)),
              const SizedBox(height: 6),
              Text(
                'You picked ${hourLabel(slot.hour)} for ${hoursLabel(flow.hours)} (${timeRange(slot.hour, flow.hours)}), '
                'but $reason. Hours can\'t be split, so please pick a time where all hours are free.',
                style: TextStyle(fontSize: 14, height: 1.45, color: s.muted),
              ),
            ]),
          ),
        ]),
        const SizedBox(height: 16),
        if (options.isNotEmpty) const Caps('Try one of these', bottom: 8),
        if (options.isEmpty)
          Text('No other ${flow.hours}-hour slot is free on this day. Try the other court or another date.',
              style: TextStyle(fontSize: 14, color: s.danger)),
        for (final (label, h, len) in options)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Material(
              color: s.bg,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12), side: BorderSide(color: s.border)),
              child: InkWell(
                borderRadius: BorderRadius.circular(12),
                onTap: () {
                  flow.selectStart(h, withHours: len);
                  Navigator.of(ctx).pop();
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
                  child: Row(children: [
                    Expanded(child: Text('$label · ${hoursLabel(len)}', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: s.text))),
                    Text(peso(flow.pricing.courtTotal(h, len)), style: TextStyle(fontSize: 13, color: s.accent)),
                  ]),
                ),
              ),
            ),
          ),
        const SizedBox(height: 4),
        EButton('Pick another time myself', kind: BtnKind.outline, height: 44, fontSize: 14, onPressed: () => Navigator.of(ctx).pop()),
      ]);
    });
  }

  @override
  Widget build(BuildContext context) {
    final flow = context.watch<BookingFlowViewModel>();
    final t = context.ember;
    final p = flow.pricing;
    final start = flow.startHour;

    return EPage(
      title: 'Pick date and time',
      trailing: Text('Step 1 of 3', style: TextStyle(fontSize: 13, color: t.muted)),
      body: RefreshIndicator(
        color: t.surface.accent,
        onRefresh: flow.loadDay,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
          children: [
            CourtTabs(courts: flow.courts, selectedId: flow.court.id, onPick: flow.selectCourt),
            const SizedBox(height: 24),
            Row(children: [
              const Expanded(child: H2('Date', size: 16)),
              EButton('Calendar', kind: BtnKind.outline, icon: Icons.calendar_today_outlined, expand: false, height: 40, fontSize: 13,
                  onPressed: () async {
                final d = await showEmberCalendar(context, flow.date);
                if (d != null) flow.selectDate(d);
              }),
            ]),
            const SizedBox(height: 12),
            DateStrip(
              start: flow.date.difference(dateOnly(DateTime.now())).inDays < 7 ? dateOnly(DateTime.now()) : flow.date.subtract(const Duration(days: 3)),
              selected: flow.date,
              onPick: flow.selectDate,
            ),
            const SizedBox(height: 24),
            const H2('How long?', size: 16),
            const SizedBox(height: 12),
            Row(children: [
              for (var h = 1; h <= p.maxHours; h++) ...[
                Pill(hoursLabel(h), expand: true, radius: 12, height: 48, fontSize: 15, selected: flow.hours == h, onTap: () => flow.selectHours(h)),
                if (h < p.maxHours) const SizedBox(width: 8),
              ],
            ]),
            const SizedBox(height: 24),
            Row(children: [
              const Expanded(child: H2('Start time', size: 16)),
              Text('Open ${hourLabel(p.openHour)} – ${hourLabel(p.closeHour)}', style: TextStyle(fontSize: 13, color: t.muted)),
            ]),
            const SizedBox(height: 12),
            if (flow.day == null)
              Padding(padding: const EdgeInsets.all(32), child: Center(child: CircularProgressIndicator(color: t.accent)))
            else
              FlexGrid(columns: 3, children: [
                for (final s in flow.slots)
                  _SlotTile(
                    slot: s,
                    isStart: start == s.hour,
                    included: start != null && s.hour > start && s.hour < start + flow.hours,
                    onTap: () => s.isOpen
                        ? flow.selectStart(s.hour)
                        : (s.state == SlotState.nextHourTaken || s.state == SlotState.tooLate)
                            ? _warn(context, s)
                            : null,
                  ),
              ]),
            if (flow.lostPick != null && flow.day != null) ...[
              const SizedBox(height: 16),
              _LostPickCard(flow: flow),
            ],
            const SizedBox(height: 16),
            ECard(
              radius: 14,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              builder: (s) => Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Icon(Icons.lock_outline, size: 18, color: s.accent),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Every hour you book is locked for you. Example: 3 PM for 2 hours locks 3–5 PM, so no one else can book 4 PM. '
                    'A start time is only open if all its hours are free.',
                    style: TextStyle(fontSize: 13, height: 1.45, color: s.muted),
                  ),
                ),
              ]),
            ),
          ],
        ),
      ),
      bottom: Row(children: [
        Expanded(
          child: Builder(builder: (c) {
            final s = c.ember;
            return Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(
                start == null ? 'Pick a start time' : '${flow.court.name} · ${shortDate(flow.date)} · ${timeRange(start, flow.hours)}',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(fontSize: 13, color: s.muted),
              ),
              const SizedBox(height: 2),
              Text(peso(flow.selectedPrice), style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: s.text)),
            ]);
          }),
        ),
        const SizedBox(width: 16),
        SizedBox(width: 150, child: EButton('Continue', busy: flow.busy, onPressed: start == null ? null : () => _continue(context))),
      ]),
    );
  }
}

class _SlotTile extends StatelessWidget {
  const _SlotTile({required this.slot, required this.isStart, required this.included, required this.onTap});
  final Slot slot;
  final bool isStart;
  final bool included;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final s = context.ember.surface;
    final open = slot.isOpen;
    final soft = slot.state == SlotState.nextHourTaken || slot.state == SlotState.tooLate;
    final off = !open && !included;
    final strike = slot.state == SlotState.booked || slot.state == SlotState.closed || slot.state == SlotState.past;
    final sub = isStart
        ? 'Start'
        : included
            ? 'Included'
            : open
                ? peso(slot.price)
                : slot.state.label;
    final bg = isStart ? s.accent : included ? s.accentSoft2 : off ? s.panel : s.card;
    final fg = isStart ? s.onAccent : included ? s.accentStrong : off ? s.faint : s.text;
    final bd = isStart || included ? s.accent : off ? s.track : s.border;
    return Semantics(
      button: true,
      enabled: open || soft,
      selected: isStart,
      label: '${hourLabel(slot.hour)}, $sub',
      child: OnSurface(
        child: Material(
          color: bg,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12), side: BorderSide(color: bd)),
          child: InkWell(
            borderRadius: BorderRadius.circular(12),
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                Text(hourLabel(slot.hour),
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: fg,
                      decoration: strike && !included ? TextDecoration.lineThrough : null,
                      decorationColor: fg,
                    )),
                const SizedBox(height: 2),
                Text(sub, maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: fg)),
              ]),
            ),
          ),
        ),
      ),
    );
  }
}

/// "7 PM doesn't fit 3 hours: 8 PM is already booked" + one-tap fixes.
class _LostPickCard extends StatelessWidget {
  const _LostPickCard({required this.flow});
  final BookingFlowViewModel flow;

  @override
  Widget build(BuildContext context) {
    final lost = flow.lostPick!;
    final sug = flow.suggestionsFor(lost.hour);
    final options = <(int, int)>[
      if (sug.shorter != null) (lost.hour, sug.shorter!),
      for (final h in sug.nearby) (h, flow.hours),
    ];
    return ECard(
      radius: 14,
      color: (s) => s.accentSoft,
      borderColor: (s) => s.accentBorder,
      builder: (s) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Icon(Icons.info_outline, size: 20, color: s.accentStrong),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              "${hourLabel(lost.hour)} doesn't fit ${hoursLabel(lost.hours)}: ${lost.reason}. "
              "${options.isEmpty ? 'Try the other court or another date.' : 'Pick one of these instead:'}",
              style: TextStyle(fontSize: 14, height: 1.45, color: s.text),
            ),
          ),
          InkWell(
            onTap: flow.dismissLostPick,
            child: Padding(padding: const EdgeInsets.all(2), child: Icon(Icons.close, size: 18, color: s.muted)),
          ),
        ]),
        if (options.isNotEmpty) ...[
          const SizedBox(height: 12),
          Wrap(spacing: 8, runSpacing: 8, children: [
            for (final (h, len) in options)
              Pill('${timeRange(h, len)} · ${peso(flow.pricing.courtTotal(h, len))}',
                  radius: 999, height: 40, fontSize: 13, selected: false, onTap: () => flow.selectStart(h, withHours: len)),
          ]),
        ],
      ]),
    );
  }
}
