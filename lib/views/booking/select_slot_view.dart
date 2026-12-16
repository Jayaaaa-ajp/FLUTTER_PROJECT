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
      // Keep the hold when the player comes back to step 1: pressing
      // Continue again reuses it (see holdSlot). It is released when they
      // pick a different time or leave the booking flow.
    } else {
      toast(context, flow.error);
    }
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
            Row(children: [
              const Expanded(child: H2('Pick your hours', size: 16)),
              Text('Open ${hourLabel(p.openHour)} – ${hourLabel(p.closeHour)}', style: TextStyle(fontSize: 13, color: t.muted)),
            ]),
            const SizedBox(height: 4),
            Text('Tap a start time, then tap the next hours to play longer. Up to ${flow.maxHours} hours per booking.',
                style: TextStyle(fontSize: 13, height: 1.4, color: t.muted)),
            const SizedBox(height: 12),
            if (flow.day == null)
              Padding(padding: const EdgeInsets.all(32), child: Center(child: CircularProgressIndicator(color: t.accent)))
            else
              FlexGrid(columns: 3, children: [
                for (final s in flow.hourSlots)
                  _SlotTile(
                    slot: s,
                    isStart: start == s.hour,
                    included: start != null && s.hour > start && s.hour < start + flow.hours,
                    onTap: () {
                      final msg = flow.tapHour(s.hour);
                      if (msg != null) toast(context, msg);
                    },
                  ),
              ]),
            const SizedBox(height: 16),
            _TotalHoursCard(flow: flow),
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
                    'Every hour you book is locked for you. Example: 3 PM + 4 PM locks 3–5 PM, so no one else can book 4 PM. '
                    'Your hours must be next to each other.',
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
                start == null ? 'Pick your hours' : '${flow.court.name} · ${shortDate(flow.date)} · ${timeRange(start, flow.hours)}',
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

/// Shows how many hours are picked so far, out of the limit.
class _TotalHoursCard extends StatelessWidget {
  const _TotalHoursCard({required this.flow});
  final BookingFlowViewModel flow;

  @override
  Widget build(BuildContext context) {
    final start = flow.startHour;
    final picked = start == null ? 0 : flow.hours;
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
              picked == 0 ? 'No hours picked yet' : '${hoursLabel(picked)} · ${timeRange(start!, picked)}',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: s.text),
            ),
          ]),
        ),
        const SizedBox(width: 12),
        Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
          Text('$picked / ${flow.maxHours}', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: picked > 0 ? s.accent : s.muted)),
          const SizedBox(height: 6),
          Row(children: [
            for (var i = 0; i < flow.maxHours; i++)
              Container(
                width: 14,
                height: 6,
                margin: EdgeInsets.only(left: i == 0 ? 0 : 4),
                decoration: BoxDecoration(color: i < picked ? s.accent : s.track, borderRadius: BorderRadius.circular(3)),
              ),
          ]),
        ]),
      ]),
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
