import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../view_models/bookings_view_model.dart';
import '../../core/ember_tokens.dart';
import '../widgets/customer_ui.dart';
import '../widgets/ember_ui.dart';

/// "You're offline": booking needs internet, but the saved pass still works.
class OfflineView extends StatefulWidget {
  const OfflineView({super.key, required this.onRetry});
  final Future<void> Function() onRetry;
  @override
  State<OfflineView> createState() => _OfflineViewState();
}

class _OfflineViewState extends State<OfflineView> {
  bool _checking = false;

  @override
  Widget build(BuildContext context) {
    final t = context.ember;
    final pass = context.watch<BookingsViewModel>().savedPass;
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(children: [
        const Spacer(),
        const RoundIcon(Icons.wifi_off_rounded, filled: false, size: 96),
        const SizedBox(height: 24),
        Text('You\'re offline', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700, color: t.text)),
        const SizedBox(height: 8),
        Text(
          'Booking and payment need internet so two people can\'t take the same slot. Your saved booking pass still works.',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 15, height: 1.45, color: t.muted),
        ),
        if (pass != null) ...[
          const SizedBox(height: 24),
          ECard(
            onTap: () => showEmberSheet(context, (ctx) => Column(children: [
                  ClipRRect(borderRadius: BorderRadius.circular(16), child: QrPass(code: pass.code, big: true)),
                  const SizedBox(height: 12),
                  Text('${pass.court} · ${pass.when}', style: TextStyle(fontSize: 15, color: ctx.ember.text)),
                  const SizedBox(height: 12),
                  EButton('Close', kind: BtnKind.outline, height: 44, onPressed: () => Navigator.of(ctx).pop()),
                ])),
            builder: (s) => Row(children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(color: const Color(0xFFF1F5F9), borderRadius: BorderRadius.circular(12)),
                child: const Icon(Icons.qr_code_2, color: Color(0xFF121417)),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('Saved pass · ${pass.court}', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: s.text)),
                  const SizedBox(height: 2),
                  Text(pass.when, style: TextStyle(fontSize: 13, color: s.muted)),
                ]),
              ),
              Icon(Icons.chevron_right, color: s.muted),
            ]),
          ),
        ],
        const Spacer(flex: 2),
        EButton(_checking ? 'Checking connection…' : 'Try again', icon: Icons.refresh, busy: _checking, onPressed: () async {
          setState(() => _checking = true);
          await widget.onRetry();
          if (mounted) setState(() => _checking = false);
        }),
      ]),
    );
  }
}
