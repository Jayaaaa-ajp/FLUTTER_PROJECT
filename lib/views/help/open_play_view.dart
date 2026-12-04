import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../../view_models/help_view_model.dart';
import '../../core/ember_tokens.dart';
import '../../core/formatters.dart';
import '../../models/player.dart';
import '../widgets/customer_ui.dart';
import '../widgets/ember_ui.dart';

/// Open play: join a shared session per head, pay and upload a receipt.
class OpenPlayView extends StatefulWidget {
  const OpenPlayView({super.key});
  @override
  State<OpenPlayView> createState() => _OpenPlayViewState();
}

class _OpenPlayViewState extends State<OpenPlayView> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => context.read<HelpViewModel>().loadOpenPlay());
  }

  @override
  Widget build(BuildContext context) {
    final h = context.watch<HelpViewModel>();
    final t = context.ember;
    final list = h.openPlays;

    Widget body;
    if (h.loading && list.isEmpty) {
      body = ListView(padding: const EdgeInsets.all(24), children: [
        for (var i = 0; i < 3; i++) ...[const Skeleton(height: 120, radius: 16), const SizedBox(height: 12)],
      ]);
    } else if (h.error != null && list.isEmpty) {
      body = EmptyBlock(icon: Icons.wifi_off_rounded, title: 'Can\'t load open play', message: 'Check your internet and try again.',
          action: 'Try again', outline: true, onAction: h.loadOpenPlay);
    } else {
      body = ListView(padding: const EdgeInsets.fromLTRB(24, 8, 24, 24), children: [
        ECard(
          color: (s) => s.accentSoft,
          borderColor: (s) => s.accentBorder,
          builder: (s) => Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Icon(Icons.groups_outlined, color: s.accent),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                'No group? Join an open play session. Pay per person and rotate in with other players. Bring your own paddle or rent one at the desk.',
                style: TextStyle(fontSize: 14, height: 1.45, color: s.text),
              ),
            ),
          ]),
        ),
        if (h.myJoins.isNotEmpty) ...[
          const SizedBox(height: 24),
          const Caps('You\'re joining'),
          for (final j in h.myJoins)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: ECard(
                builder: (s) => Row(children: [
                  Icon(j.status == 'cancelled' ? Icons.event_busy : Icons.event_available, color: j.status == 'cancelled' ? s.danger : s.ok),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text('${shortDate(j.date)} · ${timeRange(j.startHour, j.hours)}',
                          style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: s.text)),
                      const SizedBox(height: 2),
                      Text(
                        j.status == 'cancelled'
                            ? 'Cancelled by Pickleball App · ${pesoExact(j.amount)} refund on the way'
                            : '${j.courtName} · ${j.heads} ${j.heads == 1 ? 'player' : 'players'} · ${pesoExact(j.amount)} paid',
                        style: TextStyle(fontSize: 13, color: s.muted),
                      ),
                    ]),
                  ),
                ]),
              ),
            ),
        ],
        const SizedBox(height: 24),
        const Caps('Upcoming sessions'),
        if (list.isEmpty)
          const EmptyBlock(icon: Icons.event_note_outlined, title: 'No open play yet', message: 'The owner posts sessions here. Check back soon.')
        else
          for (final o in list)
            Padding(padding: const EdgeInsets.only(bottom: 12), child: _SessionCard(slot: o)),
      ]);
    }

    return EPage(
      title: 'Open play',
      body: RefreshIndicator(color: t.accent, onRefresh: h.loadOpenPlay, child: body),
    );
  }
}

class _SessionCard extends StatelessWidget {
  const _SessionCard({required this.slot});
  final OpenPlaySlot slot;
  @override
  Widget build(BuildContext context) {
    final o = slot;
    return ECard(
      onTap: o.full ? null : () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => JoinOpenPlayView(slot: o))),
      builder: (s) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Expanded(child: Text(o.when, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: s.text))),
          Chip2(o.full ? 'Full' : '${o.left} spots left', bg: o.full ? s.dangerSoft : s.okSoft, fg: o.full ? s.danger : s.ok),
        ]),
        const SizedBox(height: 4),
        Text('${o.courtName} · ${o.level} · ${peso(o.pricePerHead)} per person', style: TextStyle(fontSize: 14, color: s.muted)),
        const SizedBox(height: 12),
        Bar(value: o.maxPlayers == 0 ? 0 : o.joined / o.maxPlayers, height: 6),
        const SizedBox(height: 6),
        Text('${o.joined} of ${o.maxPlayers} players', style: TextStyle(fontSize: 12, color: s.muted)),
      ]),
    );
  }
}

/// Heads, method, receipt → join.
class JoinOpenPlayView extends StatefulWidget {
  const JoinOpenPlayView({super.key, required this.slot});
  final OpenPlaySlot slot;
  @override
  State<JoinOpenPlayView> createState() => _JoinOpenPlayViewState();
}

class _JoinOpenPlayViewState extends State<JoinOpenPlayView> {
  int _heads = 1;
  PayMethod _method = PayMethod.gcash;
  String? _receipt;
  String? _receiptName;
  bool _busy = false;

  int get _amount => _heads * widget.slot.pricePerHead;

  Future<void> _join() async {
    setState(() => _busy = true);
    final err = await context.read<HelpViewModel>().joinOpenPlay(widget.slot, heads: _heads, method: _method.name, receipt: _receipt!);
    if (!mounted) return;
    setState(() => _busy = false);
    if (err != null) {
      toast(context, err);
      return;
    }
    Navigator.of(context).pushReplacement(MaterialPageRoute(
      builder: (ctx) => ResultScreen(
        icon: Icons.check_rounded,
        title: 'You\'re in!',
        message: '${widget.slot.when} on ${widget.slot.courtName}. ${pesoExact(_amount)} paid for $_heads '
            '${_heads == 1 ? 'player' : 'players'}. Check in at the desk 10 minutes early.',
        primary: 'Done',
        onPrimary: () => Navigator.of(ctx).pop(),
      ),
    ));
  }

  @override
  Widget build(BuildContext context) {
    final o = widget.slot;
    final t = context.ember;
    final a = context.read<HelpViewModel>().accounts;
    return EPage(
      title: 'Join open play',
      body: ListView(padding: const EdgeInsets.fromLTRB(24, 8, 24, 24), children: [
        ECard(
          builder: (s) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(o.when, style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700, color: s.text)),
            const SizedBox(height: 4),
            Text('${o.courtName} · ${o.level} · ${o.left} spots left', style: TextStyle(fontSize: 14, color: s.muted)),
          ]),
        ),
        const SizedBox(height: 16),
        ECard(
          padding: EdgeInsets.zero,
          child: CounterRow(
            title: 'Players',
            sub: '${peso(o.pricePerHead)} each',
            value: _heads,
            min: 1,
            max: o.left.clamp(1, 4),
            onChanged: (v) => setState(() => _heads = v),
            last: true,
          ),
        ),
        const SizedBox(height: 24),
        const H2('Pay with', size: 16),
        const SizedBox(height: 12),
        Row(children: [
          for (final m in PayMethod.values) ...[
            Pill(m == PayMethod.bank ? 'Bank' : m.label, expand: true, radius: 12, height: 44, fontSize: 14,
                selected: _method == m, onTap: () => setState(() => _method = m)),
            if (m != PayMethod.values.last) const SizedBox(width: 8),
          ],
        ]),
        const SizedBox(height: 12),
        ECard(
          builder: (s) => Column(children: [
            Row(children: [
              Expanded(child: Text('Send', style: TextStyle(fontSize: 14, color: s.muted))),
              Text(pesoExact(_amount), style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: s.accent)),
            ]),
            const SizedBox(height: 8),
            Row(children: [
              Expanded(child: Text('Account name', style: TextStyle(fontSize: 14, color: s.muted))),
              Text(a.accountName ?? '[Owner name] · Pickleball App', style: TextStyle(fontSize: 14, color: s.text)),
            ]),
            const SizedBox(height: 8),
            Row(children: [
              Expanded(child: Text(_method.numberLabel(a), style: TextStyle(fontSize: 14, color: s.muted))),
              Text(_method.number(a), style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: s.text)),
              IconButton(
                tooltip: 'Copy',
                icon: Icon(Icons.copy, size: 18, color: s.accent),
                onPressed: () async {
                  await Clipboard.setData(ClipboardData(text: _method.number(a)));
                  if (context.mounted) toast(context, 'Copied');
                },
              ),
            ]),
          ]),
        ),
        const SizedBox(height: 24),
        Text.rich(TextSpan(style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: t.text), children: [
          const TextSpan(text: 'Upload your receipt '),
          TextSpan(text: '*', style: TextStyle(color: t.danger)),
        ])),
        const SizedBox(height: 10),
        PhotoPickerBox(
          fileName: _receiptName,
          onPick: () async {
            final r = await pickPhoto(context);
            if (r == null) return;
            setState(() {
                _receipt = r.base64;
                _receiptName = r.name;
              });
          },
          onRemove: () => setState(() => _receipt = _receiptName = null),
        ),
        const SizedBox(height: 16),
        const NoteLine('If the owner cancels the session, you get a full refund to the same account.'),
      ]),
      bottom: _receipt == null
          ? const EButton('Upload your receipt to continue', onPressed: null)
          : EButton('Join · pay ${pesoExact(_amount)}', busy: _busy, onPressed: _join),
    );
  }
}
