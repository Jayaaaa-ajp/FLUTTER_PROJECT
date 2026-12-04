import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../view_models/help_view_model.dart';
import '../../core/ember_tokens.dart';
import '../widgets/customer_ui.dart';
import '../widgets/ember_ui.dart';

/// Send feedback: 1–5 stars, quick tags, optional message.
class SendFeedbackView extends StatefulWidget {
  const SendFeedbackView({super.key});
  @override
  State<SendFeedbackView> createState() => _SendFeedbackViewState();
}

class _SendFeedbackViewState extends State<SendFeedbackView> {
  static const _tags = ['Clean court', 'Easy booking', 'Friendly staff', 'Good lights', 'Fair price', 'Needs more slots'];
  static const _words = ['', 'Bad', 'Not great', 'Okay', 'Good', 'Great!'];
  int _rating = 0;
  final _picked = <String>{};
  final _message = TextEditingController();
  bool _busy = false;

  @override
  void dispose() {
    _message.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    setState(() => _busy = true);
    final m = _message.text.trim();
    final err = await context.read<HelpViewModel>().sendFeedback(rating: _rating, tags: _picked.toList(), message: m.isEmpty ? null : m);
    if (!mounted) return;
    setState(() => _busy = false);
    if (err != null) {
      toast(context, err);
      return;
    }
    Navigator.of(context).pushReplacement(MaterialPageRoute(
      builder: (ctx) => ResultScreen(
        icon: Icons.favorite_outline,
        title: 'Thank you!',
        message: 'Your feedback goes straight to the owner and helps make Pickleball App better.',
        primary: 'Done',
        onPrimary: () => Navigator.of(ctx).pop(),
      ),
    ));
  }

  @override
  Widget build(BuildContext context) {
    final t = context.ember;
    return EPage(
      title: 'Send feedback',
      body: ListView(padding: const EdgeInsets.fromLTRB(24, 8, 24, 24), children: [
        const SizedBox(height: 8),
        Center(child: Text('How was your game at Pickleball App?', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: t.text))),
        const SizedBox(height: 16),
        Row(mainAxisAlignment: MainAxisAlignment.center, children: [
          for (var i = 1; i <= 5; i++)
            IconButton(
              tooltip: '$i star${i == 1 ? '' : 's'}',
              iconSize: 40,
              onPressed: () => setState(() => _rating = i),
              icon: Icon(i <= _rating ? Icons.star_rounded : Icons.star_outline_rounded, color: i <= _rating ? t.accent : t.faint),
            ),
        ]),
        Center(child: Text(_rating == 0 ? 'Tap a star' : _words[_rating], style: TextStyle(fontSize: 15, color: t.muted))),
        const SizedBox(height: 24),
        const H2('What stood out?', size: 16),
        const SizedBox(height: 12),
        Wrap(spacing: 8, runSpacing: 8, children: [
          for (final tag in _tags)
            Pill(tag, radius: 999, height: 40, fontSize: 14, selected: _picked.contains(tag), onTap: () => setState(() {
                  if (!_picked.remove(tag)) _picked.add(tag);
                })),
        ]),
        const SizedBox(height: 24),
        Text.rich(TextSpan(style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: t.text), children: [
          const TextSpan(text: 'Anything else? '),
          TextSpan(text: '(optional)', style: TextStyle(fontWeight: FontWeight.w400, fontSize: 14, color: t.muted)),
        ])),
        const SizedBox(height: 8),
        EField(controller: _message, hint: 'Tell the owner what to keep or change', maxLines: 4, maxLength: 500),
        const SizedBox(height: 8),
        const NoteLine('Something broken or a payment problem? Use Report a problem so the owner can follow up.'),
      ]),
      bottom: EButton('Send feedback', busy: _busy, onPressed: _rating == 0 ? null : _send),
    );
  }
}
