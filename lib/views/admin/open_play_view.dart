import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../view_models/admin_view_model.dart';
import '../../core/ember_tokens.dart';
import '../../core/formatters.dart';
import '../../models/admin.dart';
import '../widgets/ember_ui.dart';

/// Open play (BR-12): ₱100 per head, closes the court to normal bookings.
class OpenPlayView extends StatefulWidget {
  const OpenPlayView({super.key});
  @override
  State<OpenPlayView> createState() => _OpenPlayViewState();
}

class _OpenPlayViewState extends State<OpenPlayView> {
  static const _levels = ['All levels', 'Beginners welcome', 'Intermediate and up'];

  DateTime _date = dateOnly(DateTime.now()).add(const Duration(days: 3));
  String? _courtId;
  int _hours = 3;
  int? _start;
  int _max = 12;
  int _level = 0;
  AdminDaySchedule? _day;
  bool _busy = false;
  String _msg = '';

  @override
  void initState() {
    super.initState();
    final a = context.read<AdminViewModel>();
    if (a.courts.isNotEmpty) _courtId = a.courts.first.id;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      a.loadOpenPlays();
      _loadDay();
    });
  }

  Future<void> _loadDay() async {
    setState(() => _day = null);
    final d = await context.read<AdminViewModel>().dayFor(_date);
    if (mounted) setState(() => _day = d);
  }

  bool _fits(int h, int closeHour) =>
      _day != null &&
      _courtId != null &&
      h + _hours <= closeHour &&
      [for (var i = 0; i < _hours; i++) h + i].every((x) => _day!.isFree(_courtId!, x));

  Future<void> _create(AdminViewModel a) async {
    setState(() => _busy = true);
    final err = await a.createOpenPlay(
      courtId: _courtId!,
      date: _date,
      startHour: _start!,
      hours: _hours,
      maxPlayers: _max,
      level: _levels[_level],
    );
    if (!mounted) return;
    setState(() {
      _busy = false;
      _msg = err ?? 'Created. Players can join in the app now.';
      if (err == null) _start = null;
    });
    _loadDay();
  }

  @override
  Widget build(BuildContext context) {
    final a = context.watch<AdminViewModel>();
    final t = context.ember;
    final p = a.pricing;
    final sessions = a.openPlays;
    final heads = sessions.fold<int>(0, (s, o) => s + o.heads);
    final rev = sessions.fold<int>(0, (s, o) => s + o.revenue);
    final startHours = [for (var h = p.openHour; h + 2 <= p.closeHour; h++) h];
    final st = _start != null && _fits(_start!, p.closeHour) ? _start : null;

    return EPage(
      title: 'Open play',
      body: RefreshIndicator(
        color: t.surface.accent,
        onRefresh: a.loadOpenPlays,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(24, 4, 24, 24),
          children: [
            Row(children: [
              Expanded(
                child: ECard(
                  radius: 14,
                  padding: const EdgeInsets.all(12),
                  builder: (s) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text('Players joined', style: TextStyle(fontSize: 12, color: s.muted)),
                    Text('$heads', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: s.text)),
                  ]),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: ECard(
                  radius: 14,
                  padding: const EdgeInsets.all(12),
                  builder: (s) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text('Revenue', style: TextStyle(fontSize: 12, color: s.muted)),
                    Text(peso(rev), style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: s.accent)),
                  ]),
                ),
              ),
            ]),
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(borderRadius: BorderRadius.circular(12), border: Border.all(color: t.border)),
              child: Row(children: [
                Expanded(child: Text('Price per head', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: t.text))),
                ValueStepper(
                  value: peso(p.openPlayPrice),
                  size: 38,
                  width: 60,
                  onMinus: p.openPlayPrice > 50 ? () => a.setOpenPlayPrice(p.openPlayPrice - 10) : null,
                  onPlus: p.openPlayPrice < 500 ? () => a.setOpenPlayPrice(p.openPlayPrice + 10) : null,
                ),
              ]),
            ),
            const SizedBox(height: 18),
            const H2('Create a session'),
            const SizedBox(height: 10),
            Material(
              color: Colors.transparent,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12), side: BorderSide(color: t.accent)),
              child: InkWell(
                borderRadius: BorderRadius.circular(12),
                onTap: () async {
                  final d = await showEmberCalendar(context, _date);
                  if (d == null) return;
                  setState(() {
                    _date = dateOnly(d);
                    _start = null;
                  });
                  _loadDay();
                },
                child: Container(
                  height: 46,
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Row(children: [
                    Icon(Icons.calendar_today_outlined, size: 18, color: t.accent),
                    const SizedBox(width: 8),
                    Text(DateFormat('EEE, MMM d').format(_date), style: TextStyle(fontWeight: FontWeight.w600, color: t.text)),
                    const Spacer(),
                    Text('Calendar', style: TextStyle(fontSize: 12, color: t.accent)),
                  ]),
                ),
              ),
            ),
            const SizedBox(height: 10),
            Wrap(spacing: 6, runSpacing: 6, children: [
              for (final c in a.courts)
                Pill(c.name, radius: 10, selected: _courtId == c.id, onTap: () => setState(() {
                      _courtId = c.id;
                      _start = null;
                    })),
              for (final h in const [2, 3])
                Pill('$h hrs', radius: 10, selected: _hours == h, onTap: () => setState(() {
                      _hours = h;
                      _start = null;
                    })),
            ]),
            const SizedBox(height: 10),
            if (_day == null)
              Padding(padding: const EdgeInsets.all(20), child: Center(child: CircularProgressIndicator(color: t.accent)))
            else
              GridView.count(
                crossAxisCount: 4,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                mainAxisSpacing: 6,
                crossAxisSpacing: 6,
                childAspectRatio: 2.1,
                children: [
                  for (final h in startHours)
                    Pill(hourLabel(h), radius: 10, fontSize: 13, selected: st == h, disabled: !_fits(h, p.closeHour),
                        onTap: () => setState(() {
                              _start = h;
                              _msg = '';
                            })),
                ],
              ),
            const SizedBox(height: 10),
            Wrap(spacing: 6, runSpacing: 6, children: [
              for (final m in const [8, 12, 16]) Pill('$m players', radius: 10, selected: _max == m, onTap: () => setState(() => _max = m)),
            ]),
            const SizedBox(height: 6),
            Wrap(spacing: 6, runSpacing: 6, children: [
              for (var i = 0; i < _levels.length; i++)
                Pill(_levels[i], radius: 10, selected: _level == i, onTap: () => setState(() => _level = i)),
            ]),
            const SizedBox(height: 18),
            H2('Sessions · ${sessions.length}'),
            const SizedBox(height: 10),
            if (sessions.isEmpty)
              Text('No open play sessions yet.', style: TextStyle(fontSize: 13, color: t.muted)),
            for (final o in sessions)
              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: ECard(
                  radius: 14,
                  padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
                  builder: (s) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Row(children: [
                      Expanded(
                        child: Text(
                          '${DateFormat('EEE, MMM d').format(o.date)} · ${hourLabel(o.startHour)} – ${hourLabel(o.startHour + o.hours)}',
                          style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: s.text),
                        ),
                      ),
                      Text(peso(o.revenue), style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: s.accent)),
                    ]),
                    const SizedBox(height: 6),
                    Text('${o.courtName} · ${o.level} · ${o.heads} of ${o.maxPlayers} joined',
                        style: TextStyle(fontSize: 12, color: s.muted)),
                    const SizedBox(height: 6),
                    Bar(value: o.maxPlayers == 0 ? 0 : o.heads / o.maxPlayers, height: 5),
                    const SizedBox(height: 6),
                    Text(
                      o.joins.isEmpty ? 'No players yet' : 'Sign-ups: ${o.joins.map((j) => '${j.name} ×${j.heads}').join(', ')}',
                      style: TextStyle(fontSize: 12, height: 1.5, color: s.text2),
                    ),
                    const SizedBox(height: 6),
                    OutlinedButton(
                      onPressed: () async {
                        final ok = await confirmDialog(context,
                            title: 'Cancel this session?',
                            message: o.joins.isEmpty
                                ? 'The hours open up for normal bookings again.'
                                : '${o.heads} players get a full refund (${peso(o.revenue)}) and a notification. The hours open up again.',
                            confirm: 'Cancel session',
                            danger: true);
                        if (!ok) return;
                        final err = await a.cancelOpenPlay(o.id);
                        if (mounted) setState(() => _msg = err ?? 'Session cancelled. Players get a full refund.');
                        _loadDay();
                      },
                      style: OutlinedButton.styleFrom(
                        foregroundColor: s.danger,
                        side: BorderSide(color: s.dangerBorder),
                        minimumSize: const Size(0, 34),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                        textStyle: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                      ),
                      child: const Text('Cancel session and refund'),
                    ),
                  ]),
                ),
              ),
          ],
        ),
      ),
      bottom: Column(mainAxisSize: MainAxisSize.min, children: [
        Builder(builder: (c) => SizedBox(
              height: 22,
              child: Text(_msg, textAlign: TextAlign.center, style: TextStyle(fontSize: 13, color: c.ember.accent)),
            )),
        const SizedBox(height: 4),
        EButton(
          st == null ? 'Pick a free start time' : 'Create · ${DateFormat('EEE, MMM d').format(_date)}, ${hourLabel(st)}',
          fontSize: 15,
          busy: _busy,
          onPressed: st == null ? null : () => _create(a),
        ),
      ]),
    );
  }
}
