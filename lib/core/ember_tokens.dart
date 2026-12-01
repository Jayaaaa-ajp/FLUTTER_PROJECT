import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Ember Mobile design tokens (from the Ember Mobile design canvas).
///
/// Ember theme: dark smoky charcoal with Ember Orange actions and Optic Volt
/// status badges ([dark], the default); a warm off-white light mode ([surfaceLight]).
@immutable
class EmberTokens extends ThemeExtension<EmberTokens> {
  const EmberTokens({
    required this.isDark,
    required this.onCourt,
    required this.bg,
    required this.card,
    required this.panel,
    required this.track,
    required this.border,
    required this.disabled,
    required this.text,
    required this.text2,
    required this.muted,
    required this.muted2,
    required this.faint,
    required this.faint2,
    required this.accent,
    required this.accentStrong,
    required this.accentSoft,
    required this.accentSoft2,
    required this.accentBorder,
    required this.accentSoft3,
    required this.onAccent,
    required this.primary,
    required this.onPrimary,
    required this.booked,
    required this.danger,
    required this.dangerSoft,
    required this.dangerBorder,
    required this.dangerSolid,
    required this.ok,
    required this.okSoft,
    required this.court,
  });

  final bool isDark;

  /// True for the light-mode tokens used directly on the court gradient.
  final bool onCourt;
  final Color bg, card, panel, track, border, disabled;
  final Color text, text2, muted, muted2, faint, faint2;
  final Color accent, accentStrong, accentSoft, accentSoft2, accentBorder, accentSoft3, onAccent;
  final Color primary, onPrimary, booked;
  final Color danger, dangerSoft, dangerBorder, dangerSolid;
  final Color ok, okSoft;
  final Gradient court;

  /// Light mode: warm off-white page.
  static const _lightCourt = LinearGradient(colors: [Color(0xFFFAF7F2), Color(0xFFFAF7F2)]);

  /// Dark mode: Obsidian Charcoal with a faint smoky fade.
  static const _darkCourt = LinearGradient(
    begin: Alignment(-0.34, -1),
    end: Alignment(0.34, 1),
    colors: [Color(0xFF171A1E), Color(0xFF121417), Color(0xFF0E1012)],
  );

  /// Light mode: warm off-white, white cards, burnt ember orange (#D93800)
  /// so white text on buttons stays readable outdoors.
  static const surfaceLight = EmberTokens(
    isDark: false,
    onCourt: false,
    bg: Color(0xFFFAF7F2),
    card: Color(0xFFFFFFFF),
    panel: Color(0xFFF3EEE7),
    track: Color(0xFFECE5DC),
    border: Color(0xFFE2D9CD),
    disabled: Color(0xFFEAE3D9),
    text: Color(0xFF121417),
    text2: Color(0xFF1E2229),
    muted: Color(0xFF5B6474),
    muted2: Color(0xFF6B7385),
    faint: Color(0xFFA3A9B4),
    faint2: Color(0xFFBCC1C9),
    accent: Color(0xFFD93800),
    accentStrong: Color(0xFFB32E00),
    accentSoft: Color(0xFFFFE9DE),
    accentSoft2: Color(0xFFFFD6C2),
    accentBorder: Color(0xFFFFB08A),
    accentSoft3: Color(0xFFFFF4EE),
    onAccent: Color(0xFFFFFFFF),
    primary: Color(0xFFD93800),
    onPrimary: Colors.white,
    booked: Color(0xFFE7ECF3),
    danger: Color(0xFFB91C1C),
    dangerSoft: Color(0xFFFDECEC),
    dangerBorder: Color(0xFFF5B5B5),
    dangerSolid: Color(0xFFB91C1C),
    ok: Color(0xFF4D7C0F),
    okSoft: Color(0xFFECFCCB),
    court: _lightCourt,
  );

  /// Light mode page tokens (same as the cards: the page is plain).
  static const courtLight = surfaceLight;

  /// Dark mode (main look): Obsidian Charcoal #121417, Slate Ash #1E2229
  /// cards, Ember Orange #FF5500 actions with dark text, Optic Volt #CCFF00
  /// for active/success badges, Alabaster #F8FAFC text, Cool Smoke #94A3B8.
  static const dark = EmberTokens(
    isDark: true,
    onCourt: false,
    bg: Color(0xFF121417),
    card: Color(0xFF1E2229),
    panel: Color(0xFF191C21),
    track: Color(0xFF2A2F38),
    border: Color(0xFF2E343E),
    disabled: Color(0xFF262B33),
    text: Color(0xFFF8FAFC),
    text2: Color(0xFFE2E8F0),
    muted: Color(0xFF94A3B8),
    muted2: Color(0xFF7C8BA1),
    faint: Color(0xFF5B6678),
    faint2: Color(0xFF4A5463),
    accent: Color(0xFFFF5500),
    accentStrong: Color(0xFFFF7A33),
    accentSoft: Color(0xFF2B1A12),
    accentSoft2: Color(0xFF3A2216),
    accentBorder: Color(0xFF6B2E12),
    accentSoft3: Color(0xFF221813),
    onAccent: Color(0xFF121417),
    primary: Color(0xFFFF5500),
    onPrimary: Color(0xFF121417),
    booked: Color(0xFF243042),
    danger: Color(0xFFF87171),
    dangerSoft: Color(0xFF3A1A1C),
    dangerBorder: Color(0xFF7F2A2E),
    dangerSolid: Color(0xFFDC2626),
    ok: Color(0xFFCCFF00),
    okSoft: Color(0xFF263010),
    court: _darkCourt,
  );

  /// Tokens for content inside a card in the current mode.
  EmberTokens get surface => isDark ? dark : surfaceLight;

  @override
  EmberTokens copyWith({
    bool? isDark,
    bool? onCourt,
    Color? bg,
    Color? card,
    Color? panel,
    Color? track,
    Color? border,
    Color? disabled,
    Color? text,
    Color? text2,
    Color? muted,
    Color? muted2,
    Color? faint,
    Color? faint2,
    Color? accent,
    Color? accentStrong,
    Color? accentSoft,
    Color? accentSoft2,
    Color? accentBorder,
    Color? accentSoft3,
    Color? onAccent,
    Color? primary,
    Color? onPrimary,
    Color? booked,
    Color? danger,
    Color? dangerSoft,
    Color? dangerBorder,
    Color? dangerSolid,
    Color? ok,
    Color? okSoft,
    Gradient? court,
  }) =>
      EmberTokens(
        isDark: isDark ?? this.isDark,
        onCourt: onCourt ?? this.onCourt,
        bg: bg ?? this.bg,
        card: card ?? this.card,
        panel: panel ?? this.panel,
        track: track ?? this.track,
        border: border ?? this.border,
        disabled: disabled ?? this.disabled,
        text: text ?? this.text,
        text2: text2 ?? this.text2,
        muted: muted ?? this.muted,
        muted2: muted2 ?? this.muted2,
        faint: faint ?? this.faint,
        faint2: faint2 ?? this.faint2,
        accent: accent ?? this.accent,
        accentStrong: accentStrong ?? this.accentStrong,
        accentSoft: accentSoft ?? this.accentSoft,
        accentSoft2: accentSoft2 ?? this.accentSoft2,
        accentBorder: accentBorder ?? this.accentBorder,
        accentSoft3: accentSoft3 ?? this.accentSoft3,
        onAccent: onAccent ?? this.onAccent,
        primary: primary ?? this.primary,
        onPrimary: onPrimary ?? this.onPrimary,
        booked: booked ?? this.booked,
        danger: danger ?? this.danger,
        dangerSoft: dangerSoft ?? this.dangerSoft,
        dangerBorder: dangerBorder ?? this.dangerBorder,
        dangerSolid: dangerSolid ?? this.dangerSolid,
        ok: ok ?? this.ok,
        okSoft: okSoft ?? this.okSoft,
        court: court ?? this.court,
      );

  @override
  EmberTokens lerp(ThemeExtension<EmberTokens>? other, double t) =>
      t < 0.5 ? this : (other as EmberTokens? ?? this);

  /// Full ThemeData for the Ember Mobile look in light or dark mode.
  static ThemeData theme({required bool dark}) {
    final t = dark ? EmberTokens.dark : EmberTokens.courtLight;
    final base = ThemeData(
      useMaterial3: true,
      brightness: dark ? Brightness.dark : Brightness.light,
      fontFamily: GoogleFonts.inter().fontFamily,
      scaffoldBackgroundColor: Colors.transparent,
      colorScheme: ColorScheme.fromSeed(
        seedColor: const Color(0xFFFF5500),
        brightness: dark ? Brightness.dark : Brightness.light,
      ).copyWith(primary: t.accent, surface: t.surface.card, onSurface: t.surface.text),
      extensions: [t],
    );
    return base.copyWith(
      textTheme: base.textTheme.apply(bodyColor: t.text, displayColor: t.text),
      iconTheme: IconThemeData(color: t.text),
      dividerColor: t.border,
      snackBarTheme: SnackBarThemeData(
        backgroundColor: t.surface.text,
        contentTextStyle: TextStyle(color: t.surface.card, fontSize: 14),
        behavior: SnackBarBehavior.floating,
      ),
      textSelectionTheme: TextSelectionThemeData(cursorColor: t.surface.accent),
    );
  }
}

extension EmberTokensX on BuildContext {
  /// Current Ember tokens for where this widget sits (court or card).
  EmberTokens get ember => Theme.of(this).extension<EmberTokens>() ?? EmberTokens.dark;
}

/// Switches the subtree to card ("surface") tokens: dark text on cream in
/// light mode, unchanged in dark mode.
class OnSurface extends StatelessWidget {
  const OnSurface({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final t = context.ember;
    if (!t.onCourt) return child;
    final s = t.surface;
    final theme = Theme.of(context);
    return Theme(
      data: theme.copyWith(
        extensions: [s],
        textTheme: theme.textTheme.apply(bodyColor: s.text, displayColor: s.text),
        iconTheme: IconThemeData(color: s.text),
      ),
      child: DefaultTextStyle.merge(style: TextStyle(color: s.text), child: child),
    );
  }
}
