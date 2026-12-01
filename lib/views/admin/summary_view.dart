import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../view_models/admin_view_model.dart';
import '../../core/ember_tokens.dart';
import '../../core/formatters.dart';
import '../../models/admin.dart';
import '../../models/pricing.dart';
import '../widgets/ember_ui.dart';

/// Summary reports: revenue by time frame, hours played, most/least booked
/// players and complaints, for one court or both, this week or 30 days.
class SummaryView extends StatefulWidget {
  const SummaryView({super.key});
  @override
  State<SummaryView> createState() => _SummaryViewState();
}

class _SummaryViewState extends State<SummaryView> {
  String? _court; // null = all
  int _period = 0; // 0 = last 7 days, 1 = last 30 days
  SummaryData? _data;
  String? _error;
  String _msg = '';

  int get _days => _period == 0 ? 7 : 30;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() {
      _data = null;
      _error = null;
    });
    final to = dateOnly(DateTime.now());
    final from = to.subtract(Duration(days: _days - 1));
    try {
      final d = await context.read<AdminViewModel>().summary(from, to);
      if (mounted) setState(() => _data = d);
    } catch (e) {
      if (mounted) setState(() => _error = '$e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final a = context.watch<AdminViewModel>();
    final t = context.ember;
    final d = _data;

    Widget body;
    if (_error != null) {
      body = Center(child: Text(_error!, style: TextStyle(color: t.text)));
    } else if (d == null) {
      body = Center(child: CircularProgressIndicator(color: t.accent));
    } else {
      final rows = d.rows.where((r) => _court == null || r.courtId == _court).toList();
      final op = d.openPlay.where((r) => _court == null || r.courtId == _court).toList();
      final revenue = rows.fold<int>(0, (s, r) => s + r.total) + op.fold<int>(0, (s, r) => s + r.amount);
      final hours = rows.fold<int>(0, (s, r) => s + r.hours);

      // Revenue by time frame (each hour priced at its band).
      final bandRev = [0, 0, 0, 0];
      for (final r in rows) {
        for (var h = r.startHour; h < r.startHour + r.hours; h++) {
          bandRev[Pricing.bandIndex(h)] += (r.total / r.hours).round();
        }
      }
      final maxBand = bandRev.reduce((x, y) => x > y ? x : y).clamp(1, 1 << 31);

      // Hours played per day (week) or per week (30 days).
      final bars = <(String, int)>[];
      if (_period == 0) {
        for (var i = 0; i < 7; i++) {
          final day = d.from.add(Duration(days: i));
          bars.add((DateFormat('E').format(day).substring(0, 2),
              rows.where((r) => r.date == day).fold<int>(0, (s, r) => s + r.hours)));
        }
      } else {
        for (var w = 0; w * 7 < _days; w++) {
          final start = d.from.add(Duration(days: w * 7));
          final end = start.add(const Duration(days: 7));
          bars.add(('W${w + 1}',
              rows.where((r) => !r.date.isBefore(start) && r.date.isBefore(end)).fold<int>(0, (s, r) => s + r.hours)));
        }
      }
      final maxBar = bars.map((b) => b.$2).fold<int>(1, (x, y) => x > y ? x : y);

      // Players
      final perPlayer = <String, (String, int)>{};
      for (final r in rows) {
        final key = r.playerKey ?? r.playerName;
        final cur = perPlayer[key];
        perPlayer[key] = (r.playerName, (cur?.$2 ?? 0) + r.hours);
      }
      final players = perPlayer.values.toList()..sort((x, y) => y.$2.compareTo(x.$2));
      final top = players.take(3).toList();
      final least = players.length > 3 ? players.reversed.take(3).toList().reversed.toList() : <(String, int)>[];

      // Complaints in the period
      final cutoff = d.from;
      final complaints = a.reports
          .where((r) => !dateOnly(r.createdAt).isBefore(cutoff))
          .where((r) => _court == null || r.courtId == null || r.courtId == _court)
          .toList();
      final cats = ['court_condition', 'payment', 'booking', 'other'];
      int catCount(String c) => complaints.where((r) => c == 'other' ? !cats.take(3).contains(r.category) : r.category == c).length;
      final maxCat = cats.map(catCount).fold<int>(1, (x, y) => x > y ? x : y);
      final label = '${_period == 0 ? 'Last 7 days' : 'Last 30 days'} · ${_court == null ? 'Both courts' : a.courtName(_court!)}';

      String reportText() {
        final b = StringBuffer()
          ..writeln('Ember Pickleball · Summary report')
          ..writeln(label)
          ..writeln('${DateFormat('MMM d').format(d.from)} – ${DateFormat('MMM d, y').format(d.to)}')
          ..writeln()
          ..writeln('Revenue: ${peso(revenue)}')
          ..writeln('Hours played: $hours (${(hours / _days).toStringAsFixed(1)} a day)')
          ..writeln('Players: ${players.length}')
          ..writeln('Complaints: ${complaints.length} (${complaints.where((r) => r.status != 'fixed').length} open)')
          ..writeln()
          ..writeln('Revenue by time frame:');
        for (var i = 0; i < 4; i++) {
          b.writeln('  ${Pricing.bands[i].label}: ${peso(bandRev[i])}');
        }
        b
          ..writeln()
          ..writeln('Most booked: ${top.map((p) => '${p.$1} (${p.$2} hrs)').join(', ')}');
        if (least.isNotEmpty) b.writeln('Least booked: ${least.map((p) => '${p.$1} (${p.$2} hrs)').join(', ')}');
        return b.toString();
      }

      body = RefreshIndicator(
        color: t.surface.accent,
        onRefresh: _load,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
          children: [
            ECard(
              radius: 12,
              padding: const EdgeInsets.all(4),
              builder: (s) => Row(children: [
                for (final (id, l) in [(null, 'All'), for (final c in a.courts) (c.id, c.name)])
                  Expanded(
                    child: Material(
                      color: _court == id ? s.accent : Colors.transparent,
                      borderRadius: BorderRadius.circular(9),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(9),
                        onTap: () => setState(() => _court = id),
                        child: SizedBox(
                          height: 40,
                          child: Center(
                            child: Text(l,
                                style: TextStyle(
                                    fontSize: 13, fontWeight: FontWeight.w600, color: _court == id ? s.onAccent : s.text)),
                          ),
                        ),
                      ),
                    ),
                  ),
              ]),
            ),
            const SizedBox(height: 12),
            Row(children: [
              Pill('Last 7 days', expand: true, height: 38, selected: _period == 0, onTap: () {
                setState(() => _period = 0);
                _load();
              }),
              const SizedBox(width: 8),
              Pill('Last 30 days', expand: true, height: 38, selected: _period == 1, onTap: () {
                setState(() => _period = 1);
                _load();
              }),
            ]),
            const SizedBox(height: 16),
            FlexGrid(
              columns: 2,
              spacing: 10,
              runSpacing: 10,
              children: [
                _Kpi('Revenue', peso(revenue), label),
                _Kpi('Hours played', '$hours', '${(hours / _days).toStringAsFixed(1)} hrs a day'),
                _Kpi('Players', '${players.length}', 'booked at least once'),
                _Kpi('Complaints', '${complaints.length}', '${complaints.where((r) => r.status != 'fixed').length} still open'),
              ],
            ),
            const SizedBox(height: 16),
            ECard(
              builder: (s) => Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                Text('Revenue by time frame', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: s.text)),
                const SizedBox(height: 10),
                for (var i = 0; i < 4; i++) ...[
                  Row(children: [
                    Expanded(child: Text(Pricing.bands[i].label, style: TextStyle(fontSize: 12, color: s.text2))),
                    Text(peso(bandRev[i]), style: TextStyle(fontSize: 12, color: s.text)),
                  ]),
                  const SizedBox(height: 4),
                  Bar(value: bandRev[i] / maxBand),
                  const SizedBox(height: 10),
                ],
              ]),
            ),
            const SizedBox(height: 16),
            ECard(
              builder: (s) => Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                Text('Hours played', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: s.text)),
                const SizedBox(height: 10),
                Semantics(
                  label: 'Hours played: ${bars.map((b) => '${b.$1} ${b.$2}').join(', ')}',
                  child: SizedBox(
                    height: 128,
                    child: Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
                      for (final b in bars)
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 3),
                            child: Column(mainAxisAlignment: MainAxisAlignment.end, children: [
                              Text('${b.$2}', style: TextStyle(fontSize: 11, color: s.text)),
                              const SizedBox(height: 4),
                              Container(
                                height: 76 * b.$2 / maxBar + 2,
                                decoration: BoxDecoration(
                                  color: s.primary,
                                  borderRadius: const BorderRadius.vertical(top: Radius.circular(4), bottom: Radius.circular(2)),
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(b.$1, style: TextStyle(fontSize: 10, color: s.muted)),
                            ]),
                          ),
                        ),
                    ]),
                  ),
                ),
              ]),
            ),
            const SizedBox(height: 16),
            ECard(
              padding: EdgeInsets.zero,
              builder: (s) => Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(border: Border(bottom: BorderSide(color: s.border))),
                  child: Text('Most and least booked players',
                      style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: s.text)),
                ),
                if (players.isEmpty)
                  Padding(
                    padding: const EdgeInsets.all(14),
                    child: Text('No paid bookings in this period yet.', style: TextStyle(fontSize: 13, color: s.muted)),
                  ),
                for (var i = 0; i < top.length; i++) _PlayerRow(top[i].$1, top[i].$2, i == 0 ? 'TOP' : 'MOST', s.accent),
                for (final p in least) _PlayerRow(p.$1, p.$2, 'LEAST', s.danger),
              ]),
            ),
            const SizedBox(height: 16),
            ECard(
              builder: (s) => Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                Text('Complaints', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: s.text)),
                const SizedBox(height: 10),
                Wrap(spacing: 6, runSpacing: 6, children: [
                  for (final (l, st, c) in [('New', 'sent', s.danger), ('In review', 'in_review', s.accent), ('Fixed', 'fixed', s.text)])
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                      decoration: BoxDecoration(color: s.bg, borderRadius: BorderRadius.circular(8), border: Border.all(color: s.border)),
                      child: Text.rich(TextSpan(style: TextStyle(fontSize: 12, color: s.text), children: [
                        TextSpan(text: '$l '),
                        TextSpan(
                            text: '${complaints.where((r) => r.status == st).length}',
                            style: TextStyle(fontWeight: FontWeight.w700, color: c)),
                      ])),
                    ),
                ]),
                const SizedBox(height: 10),
                for (final c in cats) ...[
                  Row(children: [
                    Expanded(
                      child: Text(
                        switch (c) {
                          'court_condition' => 'Court condition',
                          'payment' => 'Payment',
                          'booking' => 'Booking',
                          _ => 'Other',
                        },
                        style: TextStyle(fontSize: 12, color: s.text2),
                      ),
                    ),
                    Text('${catCount(c)}', style: TextStyle(fontSize: 12, color: s.text)),
                  ]),
                  const SizedBox(height: 4),
                  Bar(value: catCount(c) / maxCat, height: 6, color: s.danger),
                  const SizedBox(height: 8),
                ],
              ]),
            ),
            if (_msg.isNotEmpty) ...[
              const SizedBox(height: 12),
              ECard(
                radius: 12,
                padding: const EdgeInsets.all(12),
                color: (s) => s.accentSoft,
                borderColor: (s) => s.accentBorder,
                builder: (s) => Text(_msg, style: TextStyle(fontSize: 13, color: s.accentStrong)),
              ),
            ],
            const SizedBox(height: 8),
            _ReportButtons(onGenerate: () async {
              await Clipboard.setData(ClipboardData(text: reportText()));
              if (mounted) setState(() => _msg = 'Report generated and copied · $label. Paste it into Messenger, email or Notes.');
            }),
          ],
        ),
      );
    }

    return EPage(title: 'Summary reports', body: body);
  }
}

class _ReportButtons extends StatelessWidget {
  const _ReportButtons({required this.onGenerate});
  final VoidCallback onGenerate;
  @override
  Widget build(BuildContext context) => EButton('Generate report · copy', icon: Icons.copy_all_outlined, height: 50, onPressed: onGenerate);
}

class _Kpi extends StatelessWidget {
  const _Kpi(this.label, this.value, this.note);
  final String label;
  final String value;
  final String note;
  @override
  Widget build(BuildContext context) => ECard(
        radius: 14,
        padding: const EdgeInsets.all(14),
        builder: (s) => Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.center, children: [
          Text(label, style: TextStyle(fontSize: 12, color: s.muted)),
          const SizedBox(height: 4),
          FittedBox(child: Text(value, style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: s.text))),
          const SizedBox(height: 4),
          Text(note, maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(fontSize: 11, color: s.accent)),
        ]),
      );
}

class _PlayerRow extends StatelessWidget {
  const _PlayerRow(this.name, this.hours, this.tag, this.tagColor);
  final String name;
  final int hours;
  final String tag;
  final Color tagColor;
  @override
  Widget build(BuildContext context) {
    final s = context.ember;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(border: Border(bottom: BorderSide(color: s.track))),
      child: Row(children: [
        Expanded(
          child: Text(name, maxLines: 1, overflow: TextOverflow.ellipsis,
              style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: s.text)),
        ),
        Text(tag, style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: tagColor)),
        SizedBox(
          width: 56,
          child: Text('$hours hrs', textAlign: TextAlign.right, style: TextStyle(fontSize: 13, color: s.text2)),
        ),
      ]),
    );
  }
}
