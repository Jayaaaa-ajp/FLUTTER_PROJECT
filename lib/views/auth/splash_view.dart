import 'package:flutter/material.dart';

import '../../core/ember_tokens.dart';
import '../admin/admin_pin_view.dart' show EmberMark;

/// Splash: logo, PICKLEBALL · APP, loading bar. Fills the whole screen.
class SplashView extends StatefulWidget {
  const SplashView({super.key});
  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> with SingleTickerProviderStateMixin {
  late final _bar = AnimationController(vsync: this, duration: const Duration(milliseconds: 1400))..repeat();

  @override
  void dispose() {
    _bar.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = context.ember;
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(gradient: t.court),
        child: Stack(alignment: Alignment.center, children: [
          for (final (d, c) in [(320.0, t.disabled), (460.0, t.track)])
            Container(
              width: d,
              height: d,
              decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: c)),
            ),
          Column(mainAxisSize: MainAxisSize.min, children: [
            const EmberMark(size: 96),
            const SizedBox(height: 24),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text('PICKLEBALL', style: TextStyle(fontSize: 32, fontWeight: FontWeight.w700, letterSpacing: 6, color: t.text)),
              ),
            ),
            const SizedBox(height: 8),
            Text('APP', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, letterSpacing: 4, color: t.accent)),
          ]),
          Positioned(
            bottom: 96,
            child: Column(children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(2),
                child: SizedBox(
                  width: 120,
                  height: 3,
                  child: AnimatedBuilder(
                    animation: _bar,
                    builder: (_, _) => Stack(children: [
                      Container(color: t.disabled),
                      FractionallySizedBox(
                        widthFactor: 0.4,
                        alignment: Alignment(-1 + _bar.value * 3.5, 0),
                        child: Container(color: t.accent),
                      ),
                    ]),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text('Two courts. Book and pay in a minute.', style: TextStyle(fontSize: 13, color: t.muted)),
            ]),
          ),
        ]),
      ),
    );
  }
}
