import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../view_models/admin_view_model.dart';
import '../../core/ember_tokens.dart';
import '../../core/formatters.dart';
import '../../models/admin.dart';
import 'admin_booking_detail_view.dart';
import 'admin_shell.dart';
import '../widgets/ember_ui.dart';
import 'block_time_view.dart';

/// Schedule table: both courts, every hour, one day at a time.
class ScheduleView extends StatelessWidget {
  const ScheduleView({super.key});

  @override
  Widget build(BuildContext context) {
    final a = context.watch<AdminViewModel>();
    final t = context.ember;
    final s = a.schedule;
    final plans = s != null && s.isToday ? a.todayQueuePlans : const <String, QueuePlan?>{};

    var nB = 0, nO = 0, nH = 0, nX = 0, rev = 0;
    if (s != null) {
      for (final h in a.pricing.openHours) {
        for (final c in a.courts) {
          final cell = s.cell(c.id, h, a.pricing.rateFor(h), plans: plans);
          switch (cell.kind) {
            case CellKind.booked:
              nB++;
              rev += a.pricing.rateFor(h);
            case CellKind.open:
              nO++;
            case CellKind.holding:
            case CellKind.queued:
              nH++;
            case CellKind.closed:
              nX++;
            case CellKind.past:
              break;
          }
        }
      }
    }

    return Column(children: [
      Padding(
        padding: const EdgeInsets.fromLTRB(24, 16, 24, 12),
        child: Column(children: [
          Row(children: [
            Expanded(child: Text('Schedule', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700, color: t.text))),
            EButton('Block time',
                kind: BtnKind.outline,
                icon: Icons.block,
                expand: false,
                height: 40,
                fontSize: 13,
                onPressed: () => openAdmin(context, BlockTimeView(initialDate: a.scheduleDate))),
          ]),
          const SizedBox(height: 12),
          DatePickerRow(selected: a.scheduleDate, onPick: a.selectScheduleDate),
          const SizedBox(height: 12),
          Wrap(spacing: 12, runSpacing: 6, crossAxisAlignment: WrapCrossAlignment.center, children: [
            _Legend(fill: t.surface.booked, label: 'Booked $nB'),
            _Legend(fill: t.surface.card, border: t.border, label: 'Open $nO'),
            _Legend(fill: t.surface.accentSoft2, border: t.accent, label: 'On hold $nH'),
            _Legend(fill: t.track, label: 'Closed $nX', striped: true),
            Text(peso(rev), style: TextStyle(fontWeight: FontWeight.w600, color: t.text)),
          ]),
        ]),
      ),
      Expanded(
        child: s == null
            ? Center(child: CircularProgressIndicator(color: t.accent))
            : RefreshIndicator(
                color: t.surface.accent,
                onRefresh: a.refreshSchedule,
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                  children: [
                    Row(children: [
                      SizedBox(
                        width: 64,
                        child: Text('Time', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: t.muted2)),
                      ),
                      for (final c in a.courts)
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
                            child: Text(c.name, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: t.text)),
                          ),
                        ),
                    ]),
                    for (final h in a.pricing.openHours)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 4),
                        child: Row(children: [
                          SizedBox(
                            width: 64,
                            child: Text(hourLabel(h),
                                style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                    color: s.cell(a.courts.first.id, h, 0).past ? t.faint : t.muted)),
                          ),
                          for (final c in a.courts)
                            Expanded(
                              child: Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 2),
                                child: _Cell(
                                  cell: s.cell(c.id, h, a.pricing.rateFor(h), plans: plans),
                                  courtId: c.id,
                                  courtName: c.name,
                                  date: s.date,
                                ),
                              ),
                            ),
                        ]),
                      ),
                  ],
                ),
              ),
      ),
    ]);
  }
}

class _Legend extends StatelessWidget {
  const _Legend({required this.fill, this.border, required this.label, this.striped = false});
  final Color fill;
  final Color? border;
  final String label;
  final bool striped;
  @override
  Widget build(BuildContext context) => Row(mainAxisSize: MainAxisSize.min, children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(
            color: fill,
            borderRadius: BorderRadius.circular(3),
            border: border == null ? null : Border.all(color: border!),
          ),
        ),
        const SizedBox(width: 6),
        Text(label, style: TextStyle(fontSize: 12, color: context.ember.muted)),
      ]);
}

class _Cell extends StatelessWidget {
  const _Cell({required this.cell, required this.courtId, required this.courtName, required this.date});
  final ScheduleCell cell;
  final String courtId;
  final String courtName;
  final DateTime date;

  @override
  Widget build(BuildContext context) {
    final s = context.ember.surface;
    final b = cell.booking;
    final (Color bg, Color border, Color fg, String title, String sub) = switch (cell.kind) {
      CellKind.booked => (
          s.booked,
          s.booked,
          s.text,
          b!.playerName,
          cell.hour != b.startHour
              ? 'Hour ${cell.hour - b.startHour + 1} of ${b.hours} · locked'
              : b.hours > 1
                  ? '${b.hours} hrs · ${hourLabel(b.startHour)}–${hourLabel(b.startHour + b.hours)}'
                  : '${b.isCheckedIn ? 'Checked in' : b.hasBalance ? '50% paid' : 'Paid'} · 1 hr',
        ),
      CellKind.holding => (s.accentSoft2, s.accent, s.accentStrong, 'On hold', 'Paying now · 10 min'),
      CellKind.queued => (s.accentSoft2, s.accent, s.accentStrong, 'Queued · ${cell.queued!.name.split(' ').first}', 'Walk-in queue'),
      CellKind.closed => (
          s.track,
          s.border,
          s.muted,
          cell.blocked!.isOpenPlay ? 'Open play' : 'Closed',
          cell.blocked!.reasonLabel,
        ),
      CellKind.open => (s.card, s.border, s.muted, 'Open', peso(cell.price)),
      CellKind.past => (s.card, s.border, s.faint, '—', ''),
    };
    return Opacity(
      opacity: cell.past ? 0.5 : 1,
      child: Material(
        color: bg,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10), side: BorderSide(color: border)),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: cell.kind == CellKind.past ? null : () => _openSheet(context),
          child: CustomPaint(
            painter: cell.kind == CellKind.closed ? _Stripes(s.border.withValues(alpha: 0.6)) : null,
            child: Container(
              height: 48,
              padding: const EdgeInsets.symmetric(horizontal: 10),
              alignment: Alignment.centerLeft,
              child: Column(mainAxisAlignment: MainAxisAlignment.center, crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: fg)),
                if (sub.isNotEmpty)
                  Text(sub,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontSize: 11, color: fg.withValues(alpha: 0.8))),
              ]),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _openSheet(BuildContext context) async {
    final a = context.read<AdminViewModel>();
    final when = '$courtName · ${DateFormat('EEE, MMM d').format(date)} · ${hourLabel(cell.hour)}–${hourLabel(cell.hour + 1)}';
    var reason = 'maintenance';
    await showEmberSheet<void>(context, (ctx) {
      final s = ctx.ember;
      return StatefulBuilder(builder: (ctx, setSheet) {
        final (String title, String sub) = switch (cell.kind) {
          CellKind.booked => (cell.booking!.playerName, '${cell.booking!.code} · ${timeRange(cell.booking!.startHour, cell.booking!.hours)}'),
          CellKind.open => ('Open slot', 'Customers can book this hour now. Close it if the court can\'t be used.'),
          CellKind.holding => ('On hold', 'A customer is paying. If they don\'t finish in 10 minutes, it opens again automatically.'),
          CellKind.queued => ('Saved for the queue', '${cell.queued!.name} is next in the walk-in queue for this time.'),
          CellKind.closed => (
              'Closed',
              cell.blocked!.isOpenPlay
                  ? 'Open play session. Cancel the session in Open play to reopen these hours.'
                  : 'Reason: ${cell.blocked!.reasonLabel}. Customers see this hour as Closed.'
            ),
          CellKind.past => ('', ''),
        };
        return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Text(when, style: TextStyle(fontSize: 13, color: s.muted)),
          const SizedBox(height: 4),
          Text(title, style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: s.text)),
          const SizedBox(height: 4),
          Text(sub, style: TextStyle(fontSize: 14, height: 1.4, color: s.muted)),
          const SizedBox(height: 16),
          if (cell.kind == CellKind.booked)
            EButton('Open booking', height: 52, onPressed: () {
              Navigator.of(ctx).pop();
              openAdmin(context, AdminBookingDetailView(bookingId: cell.booking!.id));
            }),
          if (cell.kind == CellKind.open || cell.kind == CellKind.queued) ...[
            Wrap(spacing: 8, runSpacing: 8, children: [
              for (final r in const ['maintenance', 'private_event', 'bad_weather'])
                Pill(blockReasonLabel(r), selected: reason == r, onTap: () => setSheet(() => reason = r)),
            ]),
            const SizedBox(height: 16),
            EButton('Close this hour for customers', kind: BtnKind.danger, height: 52, onPressed: () async {
              Navigator.of(ctx).pop();
              final err = await a.blockHours([courtId], date, [cell.hour], reason);
              if (context.mounted) toast(context, err ?? '${hourLabel(cell.hour)} on $courtName is closed.');
            }),
          ],
          if (cell.kind == CellKind.closed && !cell.blocked!.isOpenPlay)
            EButton('Reopen this hour', kind: BtnKind.accentOutline, height: 52, onPressed: () async {
              Navigator.of(ctx).pop();
              final err = await a.unblock([cell.blocked!.id]);
              if (context.mounted) toast(context, err ?? '${hourLabel(cell.hour)} is open again.');
            }),
          EButton('Close', kind: BtnKind.ghost, height: 44, onPressed: () => Navigator.of(ctx).pop()),
        ]);
      });
    });
  }
}

/// Diagonal stripes for closed hours.
class _Stripes extends CustomPainter {
  _Stripes(this.color);
  final Color color;
  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()
      ..color = color
      ..strokeWidth = 3;
    for (double x = -size.height; x < size.width; x += 9) {
      canvas.drawLine(Offset(x, size.height), Offset(x + size.height, 0), p);
    }
  }

  @override
  bool shouldRepaint(covariant _Stripes old) => old.color != color;
}
