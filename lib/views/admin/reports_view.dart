import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../view_models/admin_view_model.dart';
import '../../core/ember_tokens.dart';
import '../../core/formatters.dart';
import '../../models/admin.dart';
import '../widgets/ember_ui.dart';

class ReportsView extends StatelessWidget {
  const ReportsView({super.key});

  @override
  Widget build(BuildContext context) {
    final a = context.watch<AdminViewModel>();
    final t = context.ember;
    final list = [...a.openReports, ...a.reports.where((r) => r.status == 'fixed')];

    return EPage(
      title: 'Customer reports',
      trailing: Text('${a.openReports.length} open', style: TextStyle(fontSize: 13, color: t.muted)),
      body: RefreshIndicator(
        color: t.surface.accent,
        onRefresh: a.loadAll,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
          children: [
            if (list.isEmpty)
              Padding(
                padding: const EdgeInsets.all(32),
                child: Text('No reports yet. Problems players send from the app show up here.',
                    textAlign: TextAlign.center, style: TextStyle(color: t.muted)),
              ),
            for (final r in list) ...[_Report(r), const SizedBox(height: 12)],
            Text('Changing a status updates the customer\'s My reports screen and sends them a notification.',
                style: TextStyle(fontSize: 13, height: 1.45, color: t.muted2)),
          ],
        ),
      ),
    );
  }
}

class _Report extends StatelessWidget {
  const _Report(this.r);
  final PlayerReport r;

  @override
  Widget build(BuildContext context) {
    final a = context.read<AdminViewModel>();
    final isNew = r.status == 'sent';
    return ECard(
      borderColor: (s) => isNew ? s.accent : s.border,
      builder: (s) => Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Row(children: [
          Expanded(
            child: Text('${r.shortId} · ${r.categoryLabel} · ${shortDate(r.createdAt).split(', ').last}',
                style: TextStyle(fontSize: 12, color: s.muted2)),
          ),
          if (isNew)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(color: s.primary, borderRadius: BorderRadius.circular(6)),
              child: Text('NEW',
                  style: TextStyle(color: s.onPrimary, fontSize: 11, fontWeight: FontWeight.w700, letterSpacing: 0.6)),
            ),
        ]),
        const SizedBox(height: 10),
        Text(r.message, style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, height: 1.4, color: s.text)),
        const SizedBox(height: 4),
        Text('From ${r.playerName}${r.bookingCode != null ? ' · ${r.bookingCode}' : ''}',
            style: TextStyle(fontSize: 13, color: s.muted)),
        Align(
          alignment: Alignment.centerLeft,
          child: TextButton.icon(
            onPressed: () => showPhotoSheet(context, title: 'Photo · ${r.shortId}', load: () => a.reportPhoto(r.id)),
            icon: Icon(Icons.image_outlined, size: 18, color: s.accent),
            label: Text('View photo', style: TextStyle(fontSize: 13, color: s.accent)),
          ),
        ),
        Container(
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(color: s.bg, borderRadius: BorderRadius.circular(12), border: Border.all(color: s.border)),
          child: Row(children: [
            for (final (v, label) in const [('sent', 'Sent'), ('in_review', 'In review'), ('fixed', 'Fixed')])
              Expanded(
                child: Semantics(
                  selected: r.status == v,
                  button: true,
                  child: Material(
                    color: r.status == v ? s.accent : Colors.transparent,
                    borderRadius: BorderRadius.circular(9),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(9),
                      onTap: r.status == v
                          ? null
                          : () async {
                              final err = await a.setReportStatus(r, v);
                              if (context.mounted) toast(context, err ?? '${firstName(r.playerName)} was notified.');
                            },
                      child: SizedBox(
                        height: 40,
                        child: Center(
                          child: Text(label,
                              style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                  color: r.status == v ? s.onAccent : s.text)),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
          ]),
        ),
      ]),
    );
  }
}
