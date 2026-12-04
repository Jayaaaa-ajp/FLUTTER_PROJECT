import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../view_models/admin_view_model.dart';
import '../../core/ember_tokens.dart';
import '../widgets/ember_ui.dart';

class AnnounceView extends StatefulWidget {
  const AnnounceView({super.key});
  @override
  State<AnnounceView> createState() => _AnnounceViewState();
}

class _AnnounceViewState extends State<AnnounceView> {
  static const _presets = {
    'Rain delay': ('Rain delay today', 'Courts are wet. Games from 3–5 PM may start 15 minutes late. We\'ll add the time back.'),
    'Maintenance': ('Court maintenance', 'One court is closed for repairs. Check the app for open hours before you come.'),
    'Holiday hours': ('Holiday hours', 'We\'re open 8 AM – 8 PM on the holiday. Book early, slots go fast!'),
    'Write my own': ('', ''),
  };

  String _preset = 'Rain delay';
  final _title = TextEditingController();
  final _body = TextEditingController();
  bool _todayOnly = true;
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    _apply('Rain delay');
  }

  void _apply(String k) {
    final (ti, b) = _presets[k]!;
    setState(() {
      _preset = k;
      _title.text = ti;
      _body.text = b;
    });
  }

  @override
  void dispose() {
    _title.dispose();
    _body.dispose();
    super.dispose();
  }

  Future<void> _send(int todayCount, int allCount) async {
    final title = _title.text.trim();
    final body = _body.text.trim();
    if (title.isEmpty || body.isEmpty) {
      toast(context, 'Add a title and a message.');
      return;
    }
    final who = _todayOnly ? '$todayCount players booked today' : 'all $allCount players';
    final ok = await confirmDialog(context, title: 'Send to $who?', message: '"$title"\n\n$body', confirm: 'Send');
    if (!ok || !mounted) return;
    setState(() => _busy = true);
    final err = await context.read<AdminViewModel>().announce(title, body, todayOnly: _todayOnly);
    if (!mounted) return;
    setState(() => _busy = false);
    toast(context, err ?? 'Sent to $who.');
    if (err == null) _apply('Write my own');
  }

  @override
  Widget build(BuildContext context) {
    final a = context.watch<AdminViewModel>();
    final t = context.ember;
    final todayCount = a.today?.distinctPlayers ?? 0;

    return EPage(
      title: 'Send announcement',
      body: ListView(
        padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
        children: [
          const H2('Start from'),
          const SizedBox(height: 12),
          Wrap(spacing: 8, runSpacing: 8, children: [
            for (final k in _presets.keys) Pill(k, selected: _preset == k, onTap: () => _apply(k)),
          ]),
          const SizedBox(height: 20),
          EField(controller: _title, label: 'Title', hint: 'Short and clear', maxLength: 40),
          const SizedBox(height: 20),
          Row(children: [
            Expanded(child: Text('Message', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: t.text))),
            ValueListenableBuilder(
              valueListenable: _body,
              builder: (_, v, _) => Text('${v.text.length}/160', style: TextStyle(fontSize: 12, color: t.muted2)),
            ),
          ]),
          const SizedBox(height: 8),
          EField(controller: _body, hint: 'What players need to know', maxLength: 160, maxLines: 3),
          const SizedBox(height: 20),
          const H2('Send to'),
          const SizedBox(height: 12),
          _Audience(
            title: 'All players',
            sub: 'Everyone with the Pickleball App app · also a banner on Home',
            selected: !_todayOnly,
            onTap: () => setState(() => _todayOnly = false),
          ),
          const SizedBox(height: 8),
          _Audience(
            title: 'Players booked today',
            sub: '$todayCount player${todayCount == 1 ? '' : 's'} with games today',
            selected: _todayOnly,
            onTap: () => setState(() => _todayOnly = true),
          ),
          if (a.announcements.isNotEmpty) ...[
            const SizedBox(height: 24),
            const H2('Live on customer app'),
            const SizedBox(height: 12),
            for (final x in a.announcements)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: ECard(
                  radius: 14,
                  padding: const EdgeInsets.fromLTRB(16, 12, 8, 12),
                  color: (s) => s.dangerSoft,
                  borderColor: (s) => s.dangerBorder,
                  builder: (s) => Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Expanded(
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text(x.title, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: s.text)),
                        const SizedBox(height: 2),
                        Text(x.message, style: TextStyle(fontSize: 13, color: s.muted)),
                      ]),
                    ),
                    TextButton(
                      onPressed: () async {
                        final err = await a.removeAnnouncement(x.id);
                        if (context.mounted) toast(context, err ?? 'Banner removed from the customer app.');
                      },
                      child: Text('Remove', style: TextStyle(color: s.accent, fontWeight: FontWeight.w600)),
                    ),
                  ]),
                ),
              ),
          ],
        ],
      ),
      bottom: EButton(
        _todayOnly ? 'Send to today\'s players' : 'Send to all players',
        icon: Icons.send_outlined,
        busy: _busy,
        onPressed: _todayOnly && todayCount == 0 ? null : () => _send(todayCount, a.playerCount),
      ),
    );
  }
}

class _Audience extends StatelessWidget {
  const _Audience({required this.title, required this.sub, required this.selected, required this.onTap});
  final String title;
  final String sub;
  final bool selected;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => Semantics(
        selected: selected,
        child: ECard(
          radius: 14,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          borderColor: (s) => selected ? s.accent : s.border,
          onTap: onTap,
          builder: (s) => Row(children: [
            Container(
              width: 20,
              height: 20,
              alignment: Alignment.center,
              decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(width: 2, color: selected ? s.accent : s.faint)),
              child: Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(shape: BoxShape.circle, color: selected ? s.accent : Colors.transparent),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(title, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: s.text)),
                const SizedBox(height: 2),
                Text(sub, style: TextStyle(fontSize: 12, color: s.muted)),
              ]),
            ),
          ]),
        ),
      );
}
