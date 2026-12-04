import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../view_models/auth_view_model.dart';
import '../../core/ember_tokens.dart';
import '../widgets/customer_ui.dart';
import '../widgets/ember_ui.dart';

/// RA 10173 privacy consent, shown once after the account is created.
class ConsentView extends StatefulWidget {
  const ConsentView({super.key});
  @override
  State<ConsentView> createState() => _ConsentViewState();
}

class _ConsentViewState extends State<ConsentView> {
  bool _agree = false;
  bool _more = false;

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthViewModel>();
    final t = context.ember;
    return EPage(
      body: ListView(
        padding: const EdgeInsets.fromLTRB(24, 32, 24, 24),
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: ECard(radius: 20, padding: const EdgeInsets.all(18), builder: (s) => Icon(Icons.verified_user_outlined, size: 30, color: s.accent)),
          ),
          const SizedBox(height: 24),
          Text('Your privacy', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w700, color: t.text)),
          const SizedBox(height: 8),
          Text('Pickleball App follows the Data Privacy Act of 2012 (RA 10173). Here is exactly what we keep and why.',
              style: TextStyle(fontSize: 15, height: 1.45, color: t.muted)),
          const SizedBox(height: 24),
          ECard(
            padding: EdgeInsets.zero,
            builder: (s) => Column(children: [
              for (final (i, (icon, title, body)) in const [
                (Icons.person_outline, 'Name, email and mobile', 'To confirm bookings and contact you if a court has a problem.'),
                (Icons.calendar_today_outlined, 'Booking history', 'So you can see past games and we can handle refunds.'),
                (Icons.receipt_long_outlined, 'Payment receipts', 'The screenshot you upload, so the owner can check your payment. We never ask for your PIN or OTP.'),
              ].indexed)
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(border: i == 2 ? null : Border(bottom: BorderSide(color: s.border))),
                  child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Icon(icon, color: s.accent),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text(title, style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: s.text)),
                        const SizedBox(height: 4),
                        Text(body, style: TextStyle(fontSize: 14, height: 1.4, color: s.muted)),
                      ]),
                    ),
                  ]),
                ),
            ]),
          ),
          const SizedBox(height: 16),
          Text('We never sell your data or share it for ads. You can download or delete your data anytime in Settings.',
              style: TextStyle(fontSize: 14, height: 1.45, color: t.muted)),
          TextButton.icon(
            style: TextButton.styleFrom(padding: EdgeInsets.zero, alignment: Alignment.centerLeft),
            onPressed: () => setState(() => _more = !_more),
            iconAlignment: IconAlignment.end,
            icon: Icon(_more ? Icons.expand_less : Icons.expand_more, color: t.accent),
            label: Text(_more ? 'Hide full Privacy Notice' : 'Read full Privacy Notice',
                style: TextStyle(fontWeight: FontWeight.w600, color: t.accent)),
          ),
          if (_more)
            for (final line in const [
              'Who sees it: only the Pickleball App owner and front desk staff.',
              'How long: while your account is open. Receipts are kept as long as tax rules require.',
              'Your rights: to be informed, access, correct, object, delete and file a complaint with the National Privacy Commission.',
              'Contact: privacy@emberpickleball.ph',
            ])
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Text(line, style: TextStyle(fontSize: 13, height: 1.45, color: t.text2)),
              ),
        ],
      ),
      bottom: Column(mainAxisSize: MainAxisSize.min, children: [
        CheckRow(
          value: _agree,
          onChanged: (v) => setState(() => _agree = v),
          label: 'I have read the Privacy Notice and agree to Pickleball App using my data for bookings.',
        ),
        const SizedBox(height: 8),
        EButton('Agree and continue', busy: auth.busy, onPressed: _agree
            ? () async {
                final ok = await auth.acceptPrivacy();
                if (!ok && context.mounted) toast(context, auth.error);
              }
            : null),
        EButton('Log out', kind: BtnKind.ghost, height: 40, fontSize: 13, onPressed: auth.signOut),
      ]),
    );
  }
}

/// "Get reminders before you play" (once, after consent).
class NotifPermissionView extends StatelessWidget {
  const NotifPermissionView({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = context.read<AuthViewModel>();
    final t = context.ember;
    Widget preview(String title, String time, String body, {double indent = 0}) => Padding(
          padding: EdgeInsets.only(left: indent, right: indent),
          child: ECard(
            radius: 20,
            builder: (s) => Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(color: s.primary, borderRadius: BorderRadius.circular(10)),
                child: Icon(Icons.radio_button_checked, color: s.accentSoft2),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Row(children: [
                    Expanded(child: Text(title, style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: s.text))),
                    Text(time, style: TextStyle(fontSize: 12, color: s.muted)),
                  ]),
                  const SizedBox(height: 4),
                  Text(body, style: TextStyle(fontSize: 13, height: 1.4, color: s.muted)),
                ]),
              ),
            ]),
          ),
        );
    return EPage(
      body: Padding(
        padding: const EdgeInsets.fromLTRB(24, 24, 24, 16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          const Spacer(),
          preview('Game in 1 hour', 'now', 'Court 1 · Sat · 6:00–8:00 PM. Show your QR at the desk.'),
          const SizedBox(height: 12),
          preview('Down payment received', '', '₱480 via GCash · your court is booked.', indent: 16),
          const SizedBox(height: 40),
          Text('Get reminders before you play', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w700, height: 1.3, color: t.text)),
          const SizedBox(height: 12),
          Text('We only send booking reminders, payment updates and court news like rain or maintenance. No ads.',
              style: TextStyle(fontSize: 16, height: 1.5, color: t.muted)),
          const Spacer(flex: 2),
          EButton('Allow notifications', onPressed: () => auth.answerNotifications(true)),
          const SizedBox(height: 8),
          EButton('Not now', kind: BtnKind.ghost, height: 48, onPressed: () => auth.answerNotifications(false)),
        ]),
      ),
    );
  }
}
