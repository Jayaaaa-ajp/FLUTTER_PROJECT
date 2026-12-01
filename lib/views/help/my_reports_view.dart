import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../view_models/help_view_model.dart';
import '../../core/ember_tokens.dart';
import '../../core/formatters.dart';
import '../../models/player.dart';
import '../widgets/customer_ui.dart';
import '../widgets/ember_ui.dart';
import 'report_problem_view.dart';

/// My reports: Sent → In review → Fixed tracker.
class MyReportsView extends StatefulWidget {
  const MyReportsView({super.key});
  @override
  State<MyReportsView> createState() => _MyReportsViewState();
}

class _MyReportsViewState extends State<MyReportsView> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => context.read<HelpViewModel>().loadReports());
  }

  @override
  Widget build(BuildContext context) {
    final h = context.watch<HelpViewModel>();
    final t = context.ember;
    final list = h.reports;

    Widget body;
    if (h.loading && list.isEmpty) {
      body = ListView(padding: const EdgeInsets.all(24), children: [
        for (var i = 0; i < 3; i++) ...[const Skeleton(height: 120, radius: 16), const SizedBox(height: 12)],
      ]);
    } else if (h.error != null && list.isEmpty) {
      body = EmptyBlock(icon: Icons.wifi_off_rounded, title: 'Can\'t load your reports', message: 'Check your internet and try again.',
          action: 'Try again', outline: true, onAction: h.loadReports);
    } else if (list.isEmpty) {
      body = EmptyBlock(
        icon: Icons.inbox_outlined,
        title: 'No reports',
        message: 'If something goes wrong with a payment, a booking or the court, tell us here.',
        action: 'Report a problem',
        onAction: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const ReportProblemView())),
      );
    } else {
      body = ListView.separated(
        padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
        itemCount: list.length,
        separatorBuilder: (_, _) => const SizedBox(height: 12),
        itemBuilder: (_, i) => _ReportCard(report: list[i]),
      );
    }

    return EPage(
      title: 'My reports',
      trailing: IconButton(
        tooltip: 'New report',
        onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const ReportProblemView())),
        icon: Icon(Icons.add, color: t.text),
      ),
      body: RefreshIndicator(color: t.accent, onRefresh: h.loadReports, child: body),
    );
  }
}

class _ReportCard extends StatelessWidget {
  const _ReportCard({required this.report});
  final MyReport report;
  @override
  Widget build(BuildContext context) {
    final r = report;
    return ECard(
      builder: (s) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Expanded(child: Text(r.categoryLabel, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: s.text))),
          Chip2(r.statusLabel, bg: r.step == 3 ? s.okSoft : s.accentSoft, fg: r.step == 3 ? s.ok : s.accentStrong),
        ]),
        const SizedBox(height: 4),
        Text('${r.shortId} · ${dateTimeShort(r.createdAt)}${r.bookingCode == null ? '' : ' · ${r.bookingCode}'}',
            style: TextStyle(fontSize: 12, color: s.muted)),
        const SizedBox(height: 8),
        Text(r.message, maxLines: 3, overflow: TextOverflow.ellipsis, style: TextStyle(fontSize: 14, height: 1.4, color: s.text2)),
        const SizedBox(height: 14),
        Row(children: [
          for (var i = 1; i <= 3; i++) ...[
            Expanded(child: Bar(value: r.step >= i ? 1 : 0, height: 6)),
            if (i < 3) const SizedBox(width: 6),
          ],
        ]),
        const SizedBox(height: 6),
        Row(children: [
          for (final (i, l) in const [(1, 'Sent'), (2, 'In review'), (3, 'Fixed')])
            Expanded(
              child: Text(l,
                  textAlign: i == 1 ? TextAlign.left : i == 2 ? TextAlign.center : TextAlign.right,
                  style: TextStyle(fontSize: 12, fontWeight: r.step == i ? FontWeight.w700 : null, color: r.step >= i ? s.text : s.muted2)),
            ),
        ]),
        const SizedBox(height: 10),
        Text(r.note, style: TextStyle(fontSize: 13, color: s.muted)),
      ]),
    );
  }
}
