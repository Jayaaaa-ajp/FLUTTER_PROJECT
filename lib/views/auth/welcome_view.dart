import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../view_models/auth_view_model.dart';
import '../../core/ember_tokens.dart';
import '../widgets/ember_ui.dart';
import 'signup_view.dart';

/// Welcome: 3 slides, then Create account / I already have an account.
class WelcomeView extends StatefulWidget {
  const WelcomeView({super.key});
  @override
  State<WelcomeView> createState() => _WelcomeViewState();
}

class _WelcomeViewState extends State<WelcomeView> {
  int _i = 0;

  static const _slides = [
    (
      Icons.event_available_outlined,
      'Two courts. No waiting.',
      'See open slots for Court 1 and Court 2 in real time and pick the hour that fits you.',
    ),
    (
      Icons.credit_card,
      'Pay first, play for sure.',
      'Pay 50% with GCash, Maya or bank transfer and upload your receipt. Then the slot is yours.',
    ),
    (Icons.notifications_none, 'Never miss your game.', 'Get a reminder before you play and show your booking QR at the front desk.'),
  ];

  @override
  Widget build(BuildContext context) {
    final t = context.ember;
    final auth = context.read<AuthViewModel>();
    final (icon, title, body) = _slides[_i];
    final last = _i == _slides.length - 1;

    return EPage(
      body: Padding(
        padding: const EdgeInsets.fromLTRB(24, 8, 24, 16),
        child: Column(
          children: [
            SizedBox(
              height: 48,
              child: Row(
                children: [
                  Container(
                    width: 28,
                    height: 28,
                    decoration: BoxDecoration(color: t.primary, borderRadius: BorderRadius.circular(7)),
                    child: Icon(Icons.local_fire_department, size: 18, color: t.surface.bg),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'EMBER',
                      maxLines: 1,
                      overflow: TextOverflow.clip,
                      style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, letterSpacing: 3.4, color: t.text),
                    ),
                  ),
                  const ThemeToggle(),
                  TextButton(
                    onPressed: auth.finishOnboarding,
                    child: Text('Skip', style: TextStyle(fontSize: 15, color: t.muted)),
                  ),
                ],
              ),
            ),
            Expanded(
              child: GestureDetector(
                onHorizontalDragEnd: (d) {
                  final v = d.primaryVelocity ?? 0;
                  if (v < -200 && !last) setState(() => _i++);
                  if (v > 200 && _i > 0) setState(() => _i--);
                },
                child: Center(
                  child: SingleChildScrollView(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 240,
                          height: 240,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: t.border),
                          ),
                          child: ECard(
                            radius: 84,
                            padding: EdgeInsets.zero,
                            builder: (s) => SizedBox(width: 168, height: 168, child: Icon(icon, size: 72, color: s.accent)),
                          ),
                        ),
                        const SizedBox(height: 40),
                        ConstrainedBox(
                          constraints: const BoxConstraints(minHeight: 128),
                          child: Column(
                            children: [
                              Text(
                                title,
                                textAlign: TextAlign.center,
                                style: TextStyle(fontSize: 28, fontWeight: FontWeight.w700, height: 1.3, color: t.text),
                              ),
                              const SizedBox(height: 16),
                              ConstrainedBox(
                                constraints: const BoxConstraints(maxWidth: 320),
                                child: Text(
                                  body,
                                  textAlign: TextAlign.center,
                                  style: TextStyle(fontSize: 16, height: 1.5, color: t.muted),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 24),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            for (var n = 0; n < 3; n++)
                              GestureDetector(
                                onTap: () => setState(() => _i = n),
                                child: AnimatedContainer(
                                  duration: const Duration(milliseconds: 200),
                                  width: n == _i ? 24 : 8,
                                  height: 8,
                                  margin: const EdgeInsets.symmetric(horizontal: 4),
                                  decoration: BoxDecoration(color: n == _i ? t.accent : t.border, borderRadius: BorderRadius.circular(4)),
                                ),
                              ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            if (!last) ...[
              EButton('Next', onPressed: () => setState(() => _i++)),
              const SizedBox(height: 64),
            ] else ...[
              EButton(
                'Create account',
                onPressed: () async {
                  await auth.finishOnboarding();
                  if (context.mounted) {
                    Navigator.of(context).push(MaterialPageRoute(builder: (_) => const SignUpView()));
                  }
                },
              ),
              const SizedBox(height: 8),
              EButton('I already have an account', kind: BtnKind.ghost, height: 48, onPressed: auth.finishOnboarding),
            ],
          ],
        ),
      ),
    );
  }
}
