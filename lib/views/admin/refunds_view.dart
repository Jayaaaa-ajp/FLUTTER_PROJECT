import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../view_models/admin_view_model.dart';
import '../../core/ember_tokens.dart';
import '../../core/formatters.dart';
import '../../models/admin.dart';
import '../widgets/ember_ui.dart';

class RefundsView extends StatelessWidget {
  const RefundsView({super.key});

  @override
  Widget build(BuildContext context) {
    final a = context.watch<AdminViewModel>();
    final t = context.ember;
    final waiting = a.waitingRefunds;
    final history = a.refunds.where((r) => r.status != 'waiting').toList();

    return EPage(
      title: 'Refund requests',
      body: RefreshIndicator(
        color: t.surface.accent,
        onRefresh: a.loadAll,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
          children: [
            Caps(waiting.isEmpty ? 'Waiting' : 'Waiting · ${waiting.length}'),
            if (waiting.isEmpty)
              Container(
                padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
                decoration: BoxDecoration(borderRadius: BorderRadius.circular(16), border: Border.all(color: t.border)),
                child: Column(children: [
                  Icon(Icons.check, color: t.accent, size: 28),
                  const SizedBox(height: 8),
                  Text('All caught up', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: t.text)),
                  const SizedBox(height: 4),
                  Text('Refund requests from players show here.', style: TextStyle(fontSize: 13, color: t.muted)),
                ]),
              )
            else
              for (final r in waiting) ...[_Waiting(r), const SizedBox(height: 12)],
            const SizedBox(height: 24),
            const Caps('History'),
            if (history.isEmpty)
              Text('Decided refunds will show here.', style: TextStyle(fontSize: 13, color: t.muted2))
            else
              ECard(
                padding: EdgeInsets.zero,
                builder: (s) => Column(children: [
                  for (final r in history)
                    Container(
                      constraints: const BoxConstraints(minHeight: 64),
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                      decoration: BoxDecoration(border: r == history.last ? null : Border(bottom: BorderSide(color: s.border))),
                      child: Row(children: [
                        Expanded(
                          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                            Text('${r.playerName} · ${peso(r.amount)}',
                                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: s.text)),
                            const SizedBox(height: 2),
                            Text(
                              r.openPlay
                                  ? 'Open play · ${shortDate(r.date)} · ${r.reason}'
                                  : '${r.code} · ${shortDate(r.date)} · cancelled ${r.noticeText}',
                              style: TextStyle(fontSize: 12, color: s.muted),
                            ),
                          ]),
                        ),
                        r.status == 'refunded'
                            ? Chip2('Refunded', bg: s.accentSoft2, fg: s.accentStrong)
                            : Chip2('Declined', bg: s.dangerSoft, fg: s.danger),
                      ]),
                    ),
                ]),
              ),
            const SizedBox(height: 16),
            Text(
              'Approved refunds go back to the same GCash, Maya or bank account. The customer is notified right away.',
              style: TextStyle(fontSize: 13, height: 1.45, color: t.muted2),
            ),
          ],
        ),
      ),
    );
  }
}

class _Waiting extends StatefulWidget {
  const _Waiting(this.r);
  final RefundRequest r;
  @override
  State<_Waiting> createState() => _WaitingState();
}

class _WaitingState extends State<_Waiting> {
  bool _busy = false;

  Future<void> _decide(bool approve) async {
    final r = widget.r;
    if (!approve) {
      final ok = await confirmDialog(context,
          title: 'Decline this refund?',
          message: '${r.playerName} will be told the refund was declined.',
          confirm: 'Decline',
          danger: true);
      if (!ok || !mounted) return;
    }
    setState(() => _busy = true);
    final err = await context.read<AdminViewModel>().decideRefund(r, approve);
    if (!mounted) return;
    setState(() => _busy = false);
    toast(context, err ?? (approve ? '${firstName(r.playerName)} was told the ${peso(r.amount)} is on the way.' : '${firstName(r.playerName)} was told the refund was declined.'));
  }

  @override
  Widget build(BuildContext context) {
    final r = widget.r;
    return ECard(
      padding: EdgeInsets.zero,
      borderColor: (s) => s.accent,
      builder: (s) => Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(crossAxisAlignment: CrossAxisAlignment.baseline, textBaseline: TextBaseline.alphabetic, children: [
              Expanded(child: Text(r.playerName, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: s.text))),
              Text(peso(r.amount), style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: s.text)),
            ]),
            const SizedBox(height: 8),
            Text(r.summary, style: TextStyle(fontSize: 14, color: s.muted)),
            const SizedBox(height: 12),
            Row(children: [
              Expanded(child: _Box('Cancelled', r.cancelledAt == null ? '—' : dateTimeShort(r.cancelledAt!))),
              const SizedBox(width: 8),
              Expanded(child: _Box('Reason', r.reason)),
            ]),
            const SizedBox(height: 12),
            Row(children: [
              Icon(r.policyAllowsRefund ? Icons.check : Icons.info_outline,
                  size: 16, color: r.policyAllowsRefund ? s.accent : s.danger),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  r.policyAllowsRefund
                      ? 'Cancelled ${r.noticeText}. Policy says full refund.'
                      : 'Cancelled ${r.noticeText}. Policy says no refund within 24 hours.',
                  style: TextStyle(fontSize: 13, color: r.policyAllowsRefund ? s.accent : s.danger),
                ),
              ),
            ]),
          ]),
        ),
        Container(
          height: 56,
          decoration: BoxDecoration(border: Border(top: BorderSide(color: s.border))),
          child: Row(children: [
            Expanded(
              child: InkWell(
                onTap: _busy ? null : () => _decide(false),
                child: Container(
                  alignment: Alignment.center,
                  decoration: BoxDecoration(border: Border(right: BorderSide(color: s.border))),
                  child: Text('Decline', style: TextStyle(color: s.danger, fontWeight: FontWeight.w600, fontSize: 15)),
                ),
              ),
            ),
            Expanded(
              child: Material(
                color: s.ok,
                child: InkWell(
                  onTap: _busy ? null : () => _decide(true),
                  child: Center(
                    child: _busy
                        ? SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2, color: s.onPrimary))
                        : Text('Approve ${peso(r.amount)}',
                            style: TextStyle(color: s.onPrimary, fontWeight: FontWeight.w600, fontSize: 15)),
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

class _Box extends StatelessWidget {
  const _Box(this.label, this.value);
  final String label;
  final String value;
  @override
  Widget build(BuildContext context) {
    final s = context.ember;
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(color: s.track, borderRadius: BorderRadius.circular(10)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(label, style: TextStyle(fontSize: 13, color: s.muted2)),
        const SizedBox(height: 2),
        Text(value, maxLines: 2, overflow: TextOverflow.ellipsis, style: TextStyle(fontSize: 13, color: s.text)),
      ]),
    );
  }
}
