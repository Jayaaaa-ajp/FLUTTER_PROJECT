import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../view_models/bookings_view_model.dart';
import '../../view_models/help_view_model.dart';
import '../../core/ember_tokens.dart';
import '../../core/formatters.dart';
import '../../models/player.dart';
import '../widgets/customer_ui.dart';
import '../widgets/ember_ui.dart';
import 'my_reports_view.dart';

/// Report a problem: category, booking (optional), message, screenshot.
class ReportProblemView extends StatefulWidget {
  const ReportProblemView({super.key, this.category, this.bookingId});
  final String? category;
  final String? bookingId;
  @override
  State<ReportProblemView> createState() => _ReportProblemViewState();
}

class _ReportProblemViewState extends State<ReportProblemView> {
  late String? _category = widget.category;
  late String? _bookingId = widget.bookingId;
  final _message = TextEditingController();
  String? _photo;
  String? _photoName;
  bool _busy = false;

  @override
  void dispose() {
    _message.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    setState(() => _busy = true);
    final err = await context.read<HelpViewModel>().sendReport(
          category: _category!,
          message: _message.text.trim(),
          bookingId: _bookingId,
          photo: _photo,
        );
    if (!mounted) return;
    setState(() => _busy = false);
    if (err != null) {
      toast(context, err);
      return;
    }
    Navigator.of(context).pushReplacement(MaterialPageRoute(
      builder: (ctx) => ResultScreen(
        icon: Icons.mark_email_read_outlined,
        title: 'Report sent',
        message: 'Thanks for telling us. The owner usually replies within a day. You can follow it in My reports.',
        primary: 'See my reports',
        onPrimary: () => Navigator.of(ctx).pushReplacement(MaterialPageRoute(builder: (_) => const MyReportsView())),
        secondary: 'Done',
        onSecondary: () => Navigator.of(ctx).pop(),
      ),
    ));
  }

  @override
  Widget build(BuildContext context) {
    final t = context.ember;
    final bookings = context.watch<BookingsViewModel>().all.where((b) => b.status != 'holding' && b.status != 'expired').take(6).toList();
    final ready = _category != null && _message.text.trim().length >= 5;

    return EPage(
      title: 'Report a problem',
      trailing: IconButton(
        tooltip: 'My reports',
        onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const MyReportsView())),
        icon: Icon(Icons.history, color: t.text),
      ),
      body: ListView(padding: const EdgeInsets.fromLTRB(24, 8, 24, 24), children: [
        const H2('What went wrong?', size: 16),
        const SizedBox(height: 12),
        Wrap(spacing: 8, runSpacing: 8, children: [
          for (final c in reportCategories)
            Pill(reportCategoryLabel(c), radius: 999, height: 40, fontSize: 14, selected: _category == c, onTap: () => setState(() => _category = c)),
        ]),
        if (bookings.isNotEmpty) ...[
          const SizedBox(height: 24),
          Text.rich(TextSpan(style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: t.text), children: [
            const TextSpan(text: 'Which booking? '),
            TextSpan(text: '(optional)', style: TextStyle(fontWeight: FontWeight.w400, fontSize: 14, color: t.muted)),
          ])),
          const SizedBox(height: 12),
          SizedBox(
            height: 64,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: bookings.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (_, i) {
                final b = bookings[i];
                final sel = _bookingId == b.id;
                return ECard(
                  radius: 12,
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                  borderColor: (s) => sel ? s.accent : s.border,
                  onTap: () => setState(() => _bookingId = sel ? null : b.id),
                  builder: (s) => Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.center, children: [
                    Text(b.code, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: sel ? s.accent : s.text)),
                    const SizedBox(height: 2),
                    Text('${shortDate(b.date)} · ${hourLabel(b.startHour)}', style: TextStyle(fontSize: 12, color: s.muted)),
                  ]),
                );
              },
            ),
          ),
        ],
        const SizedBox(height: 24),
        const H2('Tell us what happened', size: 16),
        const SizedBox(height: 8),
        EField(
          controller: _message,
          hint: _category == 'payment'
              ? 'Example: I sent ₱450 by GCash but my booking says the hold ran out.'
              : 'Example: The net on Court 2 is loose.',
          maxLines: 4,
          maxLength: 500,
          onChanged: (_) => setState(() {}),
        ),
        const SizedBox(height: 16),
        Text.rich(TextSpan(style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: t.text), children: [
          const TextSpan(text: 'Add a photo '),
          TextSpan(text: '(optional)', style: TextStyle(fontWeight: FontWeight.w400, fontSize: 14, color: t.muted)),
        ])),
        const SizedBox(height: 4),
        Text('A screenshot of your receipt or a photo of the court helps.', style: TextStyle(fontSize: 13, color: t.muted)),
        const SizedBox(height: 10),
        PhotoPickerBox(
          fileName: _photoName,
          addedLabel: 'Photo added',
          label: 'Add photo',
          onPick: () async {
            final r = await pickPhoto(context);
            if (r == null) return;
            setState(() {
                _photo = r.base64;
                _photoName = r.name;
              });
          },
          onRemove: () => setState(() => _photo = _photoName = null),
        ),
        const SizedBox(height: 16),
        const NoteLine('The owner sees your name, the booking and this message. For urgent problems at the court, ask the front desk.'),
      ]),
      bottom: EButton('Send report', busy: _busy, onPressed: ready ? _send : null),
    );
  }
}
