import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../view_models/admin_view_model.dart';
import '../../core/ember_tokens.dart';
import '../../core/formatters.dart';
import '../../models/admin.dart';
import '../widgets/ember_ui.dart';

/// Close hours for repairs, events, weather or holidays; list and reopen them.
class BlockTimeView extends StatefulWidget {
  const BlockTimeView({super.key, this.initialDate});
  final DateTime? initialDate;
  @override
  State<BlockTimeView> createState() => _BlockTimeViewState();
}

class _BlockTimeViewState extends State<BlockTimeView> {
  static const _reasons = ['maintenance', 'private_event', 'bad_weather', 'holiday'];

  /// null = both courts
  String? _courtId;
  late DateTime _date = dateOnly(widget.initialDate ?? DateTime.now());
  AdminDaySchedule? _day;
  final Set<int> _selected = {};
  String _reason = 'maintenance';
  bool _busy = false;

  // Closed-hours list filters
  String? _fCourt;
  int _fWhen = 0; // 0 all, 1 today, 2 next 7 days, 3 later
  String? _fReason;

  @override
  void initState() {
    super.initState();
    final a = context.read<AdminViewModel>();
    if (a.courts.isNotEmpty) _courtId = a.courts.first.id;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _loadDay();
      a.loadClosedHours();
    });
  }

  Future<void> _loadDay() async {
    setState(() => _day = null);
    final d = await context.read<AdminViewModel>().dayFor(_date);
    if (mounted) setState(() => _day = d);
  }

  List<String> get _courtIds {
    final a = context.read<AdminViewModel>();
    return _courtId == null ? a.courtIds : [_courtId!];
  }

  /// Booked/held on any chosen court → can't close; closed on all → closed.
  CellKind _kind(int hour) {
    var closedAll = true;
    for (final id in _courtIds) {
      final c = _day!.cell(id, hour, 0);
      if (c.kind == CellKind.booked || c.kind == CellKind.holding) return CellKind.booked;
      if (c.kind == CellKind.past) return CellKind.past;
      if (c.kind != CellKind.closed) closedAll = false;
    }
    return closedAll ? CellKind.closed : CellKind.open;
  }

  Future<void> _submit() async {
    final hours = _selected.toList()..sort();
    setState(() => _busy = true);
    final err = await context.read<AdminViewModel>().blockHours(_courtIds, _date, hours, _reason);
    if (!mounted) return;
    setState(() => _busy = false);
    if (err != null) {
      toast(context, err);
      return;
    }
    _selected.clear();
    await _loadDay();
    if (mounted) toast(context, 'Closed ${hours.length} hour${hours.length == 1 ? '' : 's'}. Customers see them as Closed now.');
  }

  List<ClosedHour> _filtered(List<ClosedHour> all) {
    final today = dateOnly(DateTime.now());
    return all.where((x) {
      if (_fCourt != null && x.courtId != _fCourt) return false;
      if (_fReason != null && x.reason != _fReason) return false;
      final days = x.date.difference(today).inDays;
      return switch (_fWhen) {
        1 => days == 0,
        2 => days >= 0 && days < 7,
        3 => days >= 7,
        _ => true,
      };
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final a = context.watch<AdminViewModel>();
    final t = context.ember;
    final shown = _filtered(a.closedHours);
    final reopenable = shown.where((x) => !x.openPlay).toList();
    final reasonsPresent = a.closedHours.map((x) => x.reason).toSet().toList();

    return EPage(
      title: 'Block time',
      body: ListView(
        padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
        children: [
          const H2('Court'),
          const SizedBox(height: 12),
          Row(children: [
            for (final c in a.courts) ...[
              Pill(c.name, expand: true, radius: 12, height: 44, selected: _courtId == c.id,
                  onTap: () => setState(() {
                        _courtId = c.id;
                        _selected.clear();
                      })),
              const SizedBox(width: 8),
            ],
            Pill('Both', expand: true, radius: 12, height: 44, selected: _courtId == null,
                onTap: () => setState(() {
                      _courtId = null;
                      _selected.clear();
                    })),
          ]),
          const SizedBox(height: 24),
          const H2('Date'),
          const SizedBox(height: 12),
          DatePickerRow(
            selected: _date,
            onPick: (d) {
              setState(() {
                _date = dateOnly(d);
                _selected.clear();
              });
              _loadDay();
            },
          ),
          const SizedBox(height: 24),
          Row(children: [
            const Expanded(child: H2('Hours to close')),
            TextButton(
              onPressed: _day == null
                  ? null
                  : () => setState(() {
                        _selected
                          ..clear()
                          ..addAll(a.pricing.openHours.where((h) => _kind(h) == CellKind.open));
                      }),
              child: Text('Select all open', style: TextStyle(color: t.accent, fontWeight: FontWeight.w600, fontSize: 13)),
            ),
          ]),
          const SizedBox(height: 4),
          if (_day == null)
            Padding(padding: const EdgeInsets.all(24), child: Center(child: CircularProgressIndicator(color: t.accent)))
          else
            GridView.count(
              crossAxisCount: 4,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 6,
              crossAxisSpacing: 6,
              childAspectRatio: 1.6,
              children: [
                for (final h in a.pricing.openHours)
                  Builder(builder: (_) {
                    final k = _kind(h);
                    final sel = _selected.contains(h);
                    return _HourTile(
                      hour: h,
                      sub: sel
                          ? 'Close'
                          : switch (k) {
                              CellKind.booked => 'Booked',
                              CellKind.closed => 'Closed',
                              CellKind.past => 'Passed',
                              _ => 'Open',
                            },
                      selected: sel,
                      enabled: k == CellKind.open,
                      onTap: () => setState(() => sel ? _selected.remove(h) : _selected.add(h)),
                    );
                  }),
              ],
            ),
          const SizedBox(height: 8),
          Text('Booked hours can\'t be closed here. Cancel and refund those bookings first so players aren\'t surprised.',
              style: TextStyle(fontSize: 12, height: 1.5, color: t.muted2)),
          const SizedBox(height: 24),
          const H2('Reason customers will see'),
          const SizedBox(height: 12),
          Wrap(spacing: 8, runSpacing: 8, children: [
            for (final r in _reasons) Pill(blockReasonLabel(r), selected: _reason == r, onTap: () => setState(() => _reason = r)),
          ]),
          if (a.closedHours.isNotEmpty) ...[
            const SizedBox(height: 28),
            Row(children: [
              Expanded(child: H2('Closed hours · ${shown.length}')),
              if (reopenable.isNotEmpty)
                EButton('Reopen all shown', kind: BtnKind.outline, expand: false, height: 34, fontSize: 12,
                    onPressed: () async {
                      final ok = await confirmDialog(context,
                          title: 'Reopen ${reopenable.length} hours?',
                          message: 'Customers can book them again right away.',
                          confirm: 'Reopen');
                      if (!ok || !context.mounted) return;
                      final err = await a.unblock(reopenable.map((x) => x.id).toList());
                      if (context.mounted) toast(context, err ?? 'Reopened ${reopenable.length} hours.');
                      _loadDay();
                    }),
            ]),
            const SizedBox(height: 10),
            Wrap(spacing: 6, runSpacing: 6, children: [
              Pill('All courts', height: 34, fontSize: 12, selected: _fCourt == null, onTap: () => setState(() => _fCourt = null)),
              for (final c in a.courts)
                Pill(c.name, height: 34, fontSize: 12, selected: _fCourt == c.id, onTap: () => setState(() => _fCourt = c.id)),
            ]),
            const SizedBox(height: 6),
            Wrap(spacing: 6, runSpacing: 6, children: [
              for (final (i, l) in const [(0, 'Any day'), (1, 'Today'), (2, 'Next 7 days'), (3, 'Later')])
                Pill(l, height: 34, fontSize: 12, selected: _fWhen == i, onTap: () => setState(() => _fWhen = i)),
            ]),
            const SizedBox(height: 6),
            Wrap(spacing: 6, runSpacing: 6, children: [
              Pill('All reasons', height: 34, fontSize: 12, selected: _fReason == null, onTap: () => setState(() => _fReason = null)),
              for (final r in reasonsPresent)
                Pill(blockReasonLabel(r), height: 34, fontSize: 12, selected: _fReason == r, onTap: () => setState(() => _fReason = r)),
            ]),
            const SizedBox(height: 10),
            if (shown.isEmpty)
              Text('No closed hours match this filter.', style: TextStyle(fontSize: 13, color: t.muted2))
            else
              ECard(
                padding: EdgeInsets.zero,
                radius: 14,
                builder: (s) => Column(children: [
                  for (final x in shown)
                    Container(
                      constraints: const BoxConstraints(minHeight: 52),
                      padding: const EdgeInsets.only(left: 16, right: 8),
                      decoration: BoxDecoration(
                          border: x == shown.last ? null : Border(bottom: BorderSide(color: s.border))),
                      child: Row(children: [
                        Expanded(
                          child: Text(
                            '${x.courtName} · ${shortDate(x.date)} · ${hourLabel(x.hour)} · ${blockReasonLabel(x.reason)}',
                            style: TextStyle(fontSize: 14, color: s.text),
                          ),
                        ),
                        if (x.openPlay)
                          Text('Open play', style: TextStyle(fontSize: 12, color: s.muted2))
                        else
                          TextButton(
                            onPressed: () async {
                              final err = await a.unblock([x.id]);
                              if (context.mounted) toast(context, err ?? '${hourLabel(x.hour)} is open again.');
                              _loadDay();
                            },
                            child: Text('Reopen', style: TextStyle(color: s.accent, fontWeight: FontWeight.w600)),
                          ),
                      ]),
                    ),
                ]),
              ),
          ],
        ],
      ),
      bottom: Column(mainAxisSize: MainAxisSize.min, children: [
        Builder(builder: (c) => Text('Customers will see these hours as Closed right away.',
            style: TextStyle(fontSize: 13, color: c.ember.muted))),
        const SizedBox(height: 10),
        EButton(
          _selected.isEmpty
              ? 'Pick hours to close'
              : 'Close ${_selected.length} hour${_selected.length == 1 ? '' : 's'} for customers',
          kind: BtnKind.danger,
          busy: _busy,
          onPressed: _selected.isEmpty ? null : _submit,
        ),
      ]),
    );
  }
}

class _HourTile extends StatelessWidget {
  const _HourTile({required this.hour, required this.sub, required this.selected, required this.enabled, required this.onTap});
  final int hour;
  final String sub;
  final bool selected;
  final bool enabled;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final t = context.ember;
    final s = t.surface;
    final bg = selected ? s.dangerSolid : enabled ? s.card : t.track;
    final fg = selected ? s.onPrimary : enabled ? s.text : t.faint;
    return Material(
      color: bg,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
        side: BorderSide(color: selected ? s.dangerSolid : enabled ? s.border : t.track),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: enabled || selected ? onTap : null,
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          Text(hourLabel(hour), style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: fg)),
          Text(sub, style: TextStyle(fontSize: 10, color: fg)),
        ]),
      ),
    );
  }
}
