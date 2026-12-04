// The splash/loading screen must cover the whole phone screen, even inside
// the AnimatedSwitcher that gives it loose constraints.
import 'package:ember_app/core/ember_tokens.dart';
import 'package:ember_app/views/auth/splash_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('splash fills a 390x844 screen', (tester) async {
    tester.view.physicalSize = const Size(390, 844) * 3;
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: EmberTokens.theme(dark: false),
      home: AnimatedSwitcher(duration: Duration.zero, child: const SplashView()),
    ));
    final box = tester.renderObject<RenderBox>(
        find.descendant(of: find.byType(SplashView), matching: find.byType(Container)).first);
    expect(box.size, const Size(390, 844));
    expect(find.text('PICKLEBALL'), findsOneWidget);
  });
}
