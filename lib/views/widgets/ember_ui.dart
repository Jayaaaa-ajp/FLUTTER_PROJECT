import 'dart:convert';

import 'package:flutter/foundation.dart' show Uint8List;
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../view_models/theme_view_model.dart';
import '../../core/ember_tokens.dart';
import '../../core/formatters.dart';

/// Building blocks for the owner app, matching the Ember Mobile design.

/// Court-gradient page with optional top bar, bottom bar and nav.
class EPage extends StatelessWidget {
  const EPage({
    super.key,
    this.title,
    this.back = true,
    this.trailing,
    required this.body,
    this.bottom,
    this.nav,
    this.overlay,
    this.onBack,
  });

  /// Custom back action (default: pop the page).
  final VoidCallback? onBack;

  final String? title;
  final bool back;
  final Widget? trailing;
  final Widget body;

  /// Pinned action area on a cream panel (Save, Send…).
  final Widget? bottom;
  final Widget? nav;
  final Widget? overlay;

  @override
  Widget build(BuildContext context) {
    final t = context.ember;
    return Scaffold(
      backgroundColor: t.surface.bg,
      body: Container(
        decoration: BoxDecoration(gradient: t.court),
        child: Stack(children: [
          SafeArea(
            bottom: false,
            child: Column(children: [
              if (title != null)
                SizedBox(
                  height: 64,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(14, 0, 20, 0),
                    child: Row(children: [
                      if (back)
                        IconButton(
                          tooltip: 'Back',
                          onPressed: onBack ?? () => Navigator.of(context).maybePop(),
                          icon: Icon(Icons.chevron_left_rounded, size: 30, color: t.text),
                        ),
                      if (!back) const SizedBox(width: 10),
                      Expanded(
                        child: Text(title!,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: t.text)),
                      ),
                      ?trailing,
                    ]),
                  ),
                ),
              Expanded(child: body),
              if (bottom != null) BottomPanel(child: bottom!),
              ?nav,
            ]),
          ),
          ?overlay,
        ]),
      ),
    );
  }
}

/// Cream (light) / charcoal (dark) bar pinned at the bottom.
class BottomPanel extends StatelessWidget {
  const BottomPanel({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final s = context.ember.surface;
    return OnSurface(
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.fromLTRB(24, 12, 24, 16),
        decoration: BoxDecoration(color: s.panel, border: Border(top: BorderSide(color: s.track))),
        child: SafeArea(top: false, child: child),
      ),
    );
  }
}

/// Card with cream/charcoal fill. Use [builder] when the content needs the
/// card's own colors (it receives the card tokens).
class ECard extends StatelessWidget {
  const ECard({
    super.key,
    this.child,
    this.builder,
    this.padding = const EdgeInsets.all(16),
    this.radius = 16,
    this.borderColor,
    this.color,
    this.onTap,
  }) : assert(child != null || builder != null);

  final Widget? child;
  final Widget Function(EmberTokens t)? builder;
  final EdgeInsetsGeometry padding;
  final double radius;
  final Color Function(EmberTokens t)? borderColor;
  final Color Function(EmberTokens t)? color;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final s = context.ember.surface;
    return OnSurface(
      child: Material(
        color: color?.call(s) ?? s.card,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radius),
          side: BorderSide(color: borderColor?.call(s) ?? s.border),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(padding: padding, child: builder?.call(s) ?? child),
        ),
      ),
    );
  }
}

enum BtnKind { ok, danger, outline, accentOutline, ghost, dangerGhost }

/// Buttons from the design: green primary (ok), red solid (danger),
/// outlined, and text-only.
class EButton extends StatelessWidget {
  const EButton(
    this.label, {
    super.key,
    required this.onPressed,
    this.kind = BtnKind.ok,
    this.icon,
    this.busy = false,
    this.height = 56,
    this.expand = true,
    this.fontSize = 16,
  });

  final String label;
  final VoidCallback? onPressed;
  final BtnKind kind;
  final IconData? icon;
  final bool busy;
  final double height;
  final bool expand;
  final double fontSize;

  @override
  Widget build(BuildContext context) {
    final t = context.ember;
    final enabled = onPressed != null && !busy;
    final (Color bg, Color fg, Color? side) = switch (kind) {
      BtnKind.ok => enabled ? (t.primary, t.onPrimary, null) : (t.disabled, t.muted2, null),
      BtnKind.danger => enabled ? (t.dangerSolid, Colors.white, null) : (t.disabled, t.muted2, null),
      BtnKind.outline => (Colors.transparent, enabled ? t.text : t.muted2, t.border),
      BtnKind.accentOutline => (Colors.transparent, enabled ? t.accent : t.muted2, enabled ? t.accent : t.border),
      BtnKind.ghost => (Colors.transparent, enabled ? t.accent : t.muted2, null),
      BtnKind.dangerGhost => (Colors.transparent, enabled ? t.danger : t.muted2, null),
    };
    final content = busy
        ? SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2.4, color: fg))
        : Row(mainAxisSize: MainAxisSize.min, mainAxisAlignment: MainAxisAlignment.center, children: [
            if (icon != null) ...[Icon(icon, size: 18, color: fg), const SizedBox(width: 8)],
            Flexible(
              child: Text(label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(color: fg, fontSize: fontSize, fontWeight: FontWeight.w600)),
            ),
          ]);
    final solid = kind == BtnKind.ok || kind == BtnKind.danger;
    final button = Material(
      color: bg,
      elevation: 0,
      shadowColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(solid ? 14 : 14),
        side: side == null ? BorderSide.none : BorderSide(color: side),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: enabled ? onPressed : null,
        child: Container(
          height: height,
          padding: const EdgeInsets.symmetric(horizontal: 14),
          alignment: Alignment.center,
          child: content,
        ),
      ),
    );
    return expand ? SizedBox(width: double.infinity, child: button) : button;
  }
}

/// Selectable pill / chip: clay fill when selected.
class Pill extends StatelessWidget {
  const Pill(
    this.label, {
    super.key,
    required this.selected,
    required this.onTap,
    this.disabled = false,
    this.expand = false,
    this.height = 40,
    this.radius = 999,
    this.sub,
    this.fontSize = 13,
  });

  final String label;
  final bool selected;
  final VoidCallback? onTap;
  final bool disabled;
  final bool expand;
  final double height;
  final double radius;
  final String? sub;
  final double fontSize;

  @override
  Widget build(BuildContext context) {
    final t = context.ember;
    final bg = selected ? t.accent : (disabled ? t.track : Colors.transparent);
    final fg = selected ? t.onAccent : (disabled ? t.faint2 : t.text);
    final bd = selected ? t.accent : (disabled ? t.track : t.border);
    final w = Material(
      color: bg,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(radius), side: BorderSide(color: bd)),
      child: InkWell(
        borderRadius: BorderRadius.circular(radius),
        onTap: disabled ? null : onTap,
        child: Container(
          height: height,
          padding: const EdgeInsets.symmetric(horizontal: 14),
          alignment: Alignment.center,
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Text(label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(color: fg, fontWeight: FontWeight.w600, fontSize: fontSize)),
            if (sub != null)
              Text(sub!,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(color: fg.withValues(alpha: 0.8), fontSize: 11)),
          ]),
        ),
      ),
    );
    return expand ? Expanded(child: w) : w;
  }
}

/// Grey caps heading: MANAGE, HISTORY, BUSINESS RULES…
class Caps extends StatelessWidget {
  const Caps(this.text, {super.key, this.bottom = 12});
  final String text;
  final double bottom;
  @override
  Widget build(BuildContext context) => Padding(
        padding: EdgeInsets.only(bottom: bottom),
        child: Text(text.toUpperCase(),
            style: TextStyle(
                fontSize: 13, fontWeight: FontWeight.w600, letterSpacing: 0.8, color: context.ember.muted2)),
      );
}

class H2 extends StatelessWidget {
  const H2(this.text, {super.key, this.size = 15});
  final String text;
  final double size;
  @override
  Widget build(BuildContext context) =>
      Text(text, style: TextStyle(fontSize: size, fontWeight: FontWeight.w600, color: context.ember.text));
}

/// Small rounded status label.
class Chip2 extends StatelessWidget {
  const Chip2(this.label, {super.key, required this.bg, required this.fg});
  final String label;
  final Color bg;
  final Color fg;
  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(999)),
        child: Text(label, style: TextStyle(color: fg, fontSize: 12, fontWeight: FontWeight.w600)),
      );
}

class AdminTag extends StatelessWidget {
  const AdminTag({super.key});
  @override
  Widget build(BuildContext context) {
    final t = context.ember;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(color: t.primary, borderRadius: BorderRadius.circular(6)),
      child: Text('ADMIN',
          style: TextStyle(color: t.onPrimary, fontSize: 12, fontWeight: FontWeight.w700, letterSpacing: 1.2)),
    );
  }
}

/// Clay info banner (accent-soft).
class InfoBanner extends StatelessWidget {
  const InfoBanner(this.text, {super.key, this.icon = Icons.info_outline});
  final String text;
  final IconData icon;
  @override
  Widget build(BuildContext context) => ECard(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        radius: 14,
        color: (s) => s.accentSoft,
        borderColor: (s) => s.accentBorder,
        builder: (s) => Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Icon(icon, size: 18, color: s.accent),
          const SizedBox(width: 12),
          Expanded(child: Text(text, style: TextStyle(fontSize: 13, height: 1.45, color: s.text2))),
        ]),
      );
}

/// Light / Dark mode switch button.
class ThemeToggle extends StatelessWidget {
  const ThemeToggle({super.key, this.wide = false});
  final bool wide;

  @override
  Widget build(BuildContext context) {
    final theme = context.watch<ThemeViewModel>();
    final t = context.ember;
    return OnSurface(
      child: Builder(builder: (context) {
        final s = context.ember;
        return Material(
          color: s.card,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(wide ? 14 : 999),
            side: BorderSide(color: s.border),
          ),
          child: InkWell(
            borderRadius: BorderRadius.circular(wide ? 14 : 999),
            onTap: theme.toggle,
            child: Container(
              height: wide ? 48 : 40,
              width: wide ? double.infinity : null,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(mainAxisSize: MainAxisSize.min, mainAxisAlignment: MainAxisAlignment.center, children: [
                Icon(t.isDark ? Icons.light_mode_outlined : Icons.dark_mode_outlined, size: 16, color: s.text),
                const SizedBox(width: 8),
                Text(t.isDark ? 'Light mode' : 'Dark mode',
                    style: TextStyle(color: s.text, fontSize: 13, fontWeight: FontWeight.w600)),
              ]),
            ),
          ),
        );
      }),
    );
  }
}

/// Row inside a list card: icon · label · badge · chevron.
class MenuRow extends StatelessWidget {
  const MenuRow({super.key, required this.icon, required this.label, required this.onTap, this.badge = 0, this.last = false});
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final int badge;
  final bool last;

  @override
  Widget build(BuildContext context) {
    final t = context.ember;
    return InkWell(
      onTap: onTap,
      child: Container(
        constraints: const BoxConstraints(minHeight: 56),
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(border: last ? null : Border(bottom: BorderSide(color: t.border))),
        child: Row(children: [
          Icon(icon, size: 20, color: t.accent),
          const SizedBox(width: 16),
          Expanded(child: Text(label, style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500, color: t.text))),
          if (badge > 0)
            Container(
              constraints: const BoxConstraints(minWidth: 22),
              height: 22,
              padding: const EdgeInsets.symmetric(horizontal: 6),
              alignment: Alignment.center,
              decoration: BoxDecoration(color: t.primary, borderRadius: BorderRadius.circular(11)),
              child: Text('$badge', style: TextStyle(color: t.onPrimary, fontSize: 12, fontWeight: FontWeight.w700)),
            ),
          const SizedBox(width: 8),
          Icon(Icons.chevron_right, size: 18, color: t.faint),
        ]),
      ),
    );
  }
}

/// 7-day strip: TODAY 29 · FRI 30 …
class DateStrip extends StatelessWidget {
  const DateStrip({super.key, required this.start, required this.selected, required this.onPick});
  final DateTime start;
  final DateTime selected;
  final ValueChanged<DateTime> onPick;

  @override
  Widget build(BuildContext context) {
    final t = context.ember;
    final today = dateOnly(DateTime.now());
    return Row(children: [
      for (var i = 0; i < 7; i++)
        Builder(builder: (_) {
          final d = dateOnly(start).add(Duration(days: i));
          final sel = d == dateOnly(selected);
          return Expanded(
            child: Padding(
              padding: EdgeInsets.only(right: i < 6 ? 4 : 0),
              child: OnSurface(
                child: Builder(builder: (context) {
                  final s = context.ember;
                  return Material(
                    color: sel ? t.accent : s.card,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                      side: BorderSide(color: sel ? t.accent : s.border),
                    ),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(12),
                      onTap: () => onPick(d),
                      child: SizedBox(
                        height: 56,
                        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                          Text(d == today ? 'TODAY' : DateFormat('EEE').format(d).toUpperCase(),
                              style: TextStyle(
                                  fontSize: 10, fontWeight: FontWeight.w600, color: sel ? t.onAccent : s.text)),
                          Text('${d.day}',
                              style: TextStyle(
                                  fontSize: 16, fontWeight: FontWeight.w700, color: sel ? t.onAccent : s.text)),
                        ]),
                      ),
                    ),
                  );
                }),
              ),
            ),
          );
        }),
    ]);
  }
}

/// "Thu, Oct 29" + Calendar button + 7-day strip.
class DatePickerRow extends StatelessWidget {
  const DatePickerRow({super.key, required this.selected, required this.onPick, this.stripStart});
  final DateTime selected;
  final ValueChanged<DateTime> onPick;
  final DateTime? stripStart;

  @override
  Widget build(BuildContext context) {
    final t = context.ember;
    final today = dateOnly(DateTime.now());
    final start = stripStart ??
        (selected.difference(today).inDays < 7 ? today : dateOnly(selected).subtract(const Duration(days: 3)));
    return Column(children: [
      Row(children: [
        Expanded(
          child: Text(DateFormat('EEE, MMM d').format(selected), style: TextStyle(fontSize: 13, color: t.muted)),
        ),
        Material(
          color: Colors.transparent,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10), side: BorderSide(color: t.accent)),
          child: InkWell(
            borderRadius: BorderRadius.circular(10),
            onTap: () async {
              final d = await showEmberCalendar(context, selected);
              if (d != null) onPick(d);
            },
            child: Container(
              height: 40,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(children: [
                Icon(Icons.calendar_today_outlined, size: 16, color: t.accent),
                const SizedBox(width: 6),
                Text('Calendar', style: TextStyle(color: t.accent, fontSize: 13, fontWeight: FontWeight.w600)),
              ]),
            ),
          ),
        ),
      ]),
      const SizedBox(height: 10),
      DateStrip(start: start, selected: selected, onPick: onPick),
    ]);
  }
}

/// Month calendar dialog, today to 60 days ahead (from the design).
Future<DateTime?> showEmberCalendar(BuildContext context, DateTime initial, {int daysAhead = 60}) {
  return showDialog<DateTime>(
    context: context,
    useRootNavigator: false,
    barrierColor: const Color(0x99121417),
    builder: (_) => _CalendarDialog(initial: initial, daysAhead: daysAhead),
  );
}

class _CalendarDialog extends StatefulWidget {
  const _CalendarDialog({required this.initial, required this.daysAhead});
  final DateTime initial;
  final int daysAhead;
  @override
  State<_CalendarDialog> createState() => _CalendarDialogState();
}

class _CalendarDialogState extends State<_CalendarDialog> {
  late DateTime _month = DateTime(widget.initial.year, widget.initial.month);
  final _first = dateOnly(DateTime.now());
  late final _last = _first.add(Duration(days: widget.daysAhead));

  @override
  Widget build(BuildContext context) {
    final s = context.ember.surface;
    final firstDow = DateTime(_month.year, _month.month, 1).weekday % 7;
    final days = DateTime(_month.year, _month.month + 1, 0).day;
    final canPrev = DateTime(_month.year, _month.month).isAfter(DateTime(_first.year, _first.month));
    final canNext = DateTime(_month.year, _month.month + 1).isBefore(DateTime(_last.year, _last.month + 1));
    return Dialog(
      backgroundColor: s.card,
      insetPadding: const EdgeInsets.all(16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20), side: BorderSide(color: s.border)),
      child: OnSurface(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Row(children: [
              IconButton(
                onPressed: canPrev ? () => setState(() => _month = DateTime(_month.year, _month.month - 1)) : null,
                icon: Icon(Icons.chevron_left, color: canPrev ? s.text : s.faint2),
              ),
              Expanded(
                child: Text(DateFormat('MMMM y').format(_month),
                    textAlign: TextAlign.center,
                    style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16, color: s.text)),
              ),
              IconButton(
                onPressed: canNext ? () => setState(() => _month = DateTime(_month.year, _month.month + 1)) : null,
                icon: Icon(Icons.chevron_right, color: canNext ? s.text : s.faint2),
              ),
            ]),
            Row(children: [
              for (final d in const ['Su', 'Mo', 'Tu', 'We', 'Th', 'Fr', 'Sa'])
                Expanded(
                  child: Text(d,
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: s.muted2)),
                ),
            ]),
            const SizedBox(height: 6),
            GridView.count(
              crossAxisCount: 7,
              shrinkWrap: true,
              mainAxisSpacing: 4,
              crossAxisSpacing: 4,
              childAspectRatio: 1.1,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                for (var i = 0; i < firstDow; i++) const SizedBox(),
                for (var day = 1; day <= days; day++)
                  Builder(builder: (_) {
                    final d = DateTime(_month.year, _month.month, day);
                    final off = d.isBefore(_first) || d.isAfter(_last);
                    final on = d == dateOnly(widget.initial);
                    return Material(
                      color: on ? s.accent : Colors.transparent,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                        side: BorderSide(color: on ? s.accent : (off ? Colors.transparent : s.border)),
                      ),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(10),
                        onTap: off ? null : () => Navigator.of(context).pop(d),
                        child: Center(
                          child: Text('$day',
                              style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: on ? s.onAccent : (off ? s.faint2 : s.text))),
                        ),
                      ),
                    );
                  }),
              ],
            ),
            const SizedBox(height: 10),
            Align(
              alignment: Alignment.centerLeft,
              child: Text('Pick any day up to ${widget.daysAhead} days ahead.',
                  style: TextStyle(fontSize: 12, color: s.muted2)),
            ),
            const SizedBox(height: 10),
            EButton('Close', kind: BtnKind.outline, height: 44, onPressed: () => Navigator.of(context).pop()),
          ]),
        ),
      ),
    );
  }
}

/// Bottom sheet with the design's handle and card background.
Future<T?> showEmberSheet<T>(BuildContext context, Widget Function(BuildContext context) builder) {
  final s = context.ember.surface;
  return showModalBottomSheet<T>(
    context: context,
    isScrollControlled: true,
    backgroundColor: s.card,
    barrierColor: const Color(0x99121417),
    shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
    builder: (ctx) => OnSurface(
      child: SafeArea(
        child: Padding(
          padding: EdgeInsets.fromLTRB(24, 12, 24, 16 + MediaQuery.of(ctx).viewInsets.bottom),
          child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(color: s.border, borderRadius: BorderRadius.circular(2)),
              ),
            ),
            const SizedBox(height: 16),
            Builder(builder: builder),
          ]),
        ),
      ),
    ),
  );
}

/// Text field styled like the design's inputs.
class EField extends StatelessWidget {
  const EField({
    super.key,
    required this.controller,
    this.label,
    this.hint,
    this.keyboard,
    this.maxLength,
    this.maxLines = 1,
    this.onChanged,
  });
  final TextEditingController controller;
  final String? label;
  final String? hint;
  final TextInputType? keyboard;
  final int? maxLength;
  final int maxLines;
  final ValueChanged<String>? onChanged;

  @override
  Widget build(BuildContext context) {
    final t = context.ember;
    final s = t.surface;
    final border = OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: s.border));
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      if (label != null) ...[
        Text(label!, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: t.text)),
        const SizedBox(height: 8),
      ],
      TextField(
        controller: controller,
        keyboardType: keyboard,
        maxLength: maxLength,
        maxLines: maxLines,
        onChanged: onChanged,
        style: TextStyle(color: s.text, fontSize: 15),
        cursorColor: s.accent,
        decoration: InputDecoration(
          counterText: '',
          hintText: hint,
          hintStyle: TextStyle(color: s.faint),
          filled: true,
          fillColor: s.card,
          contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
          border: border,
          enabledBorder: border,
          focusedBorder: border.copyWith(borderSide: BorderSide(color: s.accent)),
        ),
      ),
    ]);
  }
}

/// − value + stepper (prices).
class ValueStepper extends StatelessWidget {
  const ValueStepper({super.key, required this.value, required this.onMinus, required this.onPlus, this.size = 44, this.width = 64});
  final String value;
  final VoidCallback? onMinus;
  final VoidCallback? onPlus;
  final double size;
  final double width;

  @override
  Widget build(BuildContext context) {
    final t = context.ember;
    Widget btn(IconData i, VoidCallback? f, String label) => SizedBox(
          width: size,
          height: size,
          child: Material(
            color: Colors.transparent,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12), side: BorderSide(color: t.border)),
            child: InkWell(
              borderRadius: BorderRadius.circular(12),
              onTap: f,
              child: Icon(i, size: 18, color: f == null ? t.faint : t.text, semanticLabel: label),
            ),
          ),
        );
    return Row(mainAxisSize: MainAxisSize.min, children: [
      btn(Icons.remove, onMinus, 'Lower'),
      SizedBox(
        width: width,
        child: Text(value,
            textAlign: TextAlign.center, style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: t.text)),
      ),
      btn(Icons.add, onPlus, 'Raise'),
    ]);
  }
}

/// Bottom navigation: Dashboard · Schedule · Bookings · More.
class AdminNav extends StatelessWidget {
  const AdminNav({super.key, required this.index, required this.onTap, this.moreBadge = false, this.items = adminItems});
  final int index;
  final ValueChanged<int> onTap;

  /// Dot on the last tab (More / Profile).
  final bool moreBadge;
  final List<(IconData, String)> items;

  static const adminItems = [
    (Icons.space_dashboard_outlined, 'Dashboard'),
    (Icons.calendar_month_outlined, 'Schedule'),
    (Icons.format_list_bulleted, 'Bookings'),
    (Icons.menu, 'More'),
  ];

  /// Customer app: Home · Book · Bookings · Profile.
  static const customerItems = [
    (Icons.home_outlined, 'Home'),
    (Icons.edit_calendar_outlined, 'Book'),
    (Icons.format_list_bulleted, 'Bookings'),
    (Icons.person_outline, 'Profile'),
  ];

  List<(IconData, String)> get _items => items;

  @override
  Widget build(BuildContext context) {
    final s = context.ember.surface;
    return OnSurface(
      child: Container(
        decoration: BoxDecoration(color: s.panel, border: Border(top: BorderSide(color: s.track))),
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: SafeArea(
          top: false,
          child: SizedBox(
            height: 72,
            child: Row(children: [
              for (var i = 0; i < _items.length; i++)
                Expanded(
                  child: InkWell(
                    onTap: () => onTap(i),
                    child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                      Badge(
                        isLabelVisible: i == _items.length - 1 && moreBadge,
                        smallSize: 8,
                        backgroundColor: s.primary,
                        child: Icon(_items[i].$1, size: 22, color: i == index ? s.accent : s.muted),
                      ),
                      const SizedBox(height: 4),
                      Text(_items[i].$2,
                          style: TextStyle(
                              fontSize: 12,
                              fontWeight: i == index ? FontWeight.w600 : FontWeight.w500,
                              color: i == index ? s.accent : s.muted)),
                    ]),
                  ),
                ),
            ]),
          ),
        ),
      ),
    );
  }
}

/// Clay-on-cream line progress bar.
class Bar extends StatelessWidget {
  const Bar({super.key, required this.value, this.height = 8, this.color});
  final double value;
  final double height;
  final Color? color;
  @override
  Widget build(BuildContext context) {
    final t = context.ember;
    return ClipRRect(
      borderRadius: BorderRadius.circular(height / 2),
      child: LinearProgressIndicator(
        value: value.clamp(0, 1).toDouble(),
        minHeight: height,
        backgroundColor: t.track,
        color: color ?? t.accent,
      ),
    );
  }
}

/// Grid whose rows grow to fit their content (no fixed aspect ratio), so
/// large text or font scaling never overflows. Cells in a row share a height.
class FlexGrid extends StatelessWidget {
  const FlexGrid({super.key, required this.columns, required this.children, this.spacing = 8, this.runSpacing = 8});
  final int columns;
  final List<Widget> children;
  final double spacing;
  final double runSpacing;

  @override
  Widget build(BuildContext context) {
    final rows = <Widget>[];
    for (var i = 0; i < children.length; i += columns) {
      final cells = <Widget>[];
      for (var j = 0; j < columns; j++) {
        if (j > 0) cells.add(SizedBox(width: spacing));
        cells.add(Expanded(child: i + j < children.length ? children[i + j] : const SizedBox()));
      }
      if (rows.isNotEmpty) rows.add(SizedBox(height: runSpacing));
      rows.add(IntrinsicHeight(child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: cells)));
    }
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: rows);
  }
}

void toast(BuildContext context, String? message) {
  if (message == null || message.isEmpty) return;
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(message)));
}

/// Confirm dialog for actions that move money or notify players.
Future<bool> confirmDialog(
  BuildContext context, {
  required String title,
  required String message,
  required String confirm,
  bool danger = false,
}) async {
  final ok = await showEmberSheet<bool>(
    context,
    (ctx) => Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Text(title, style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: ctx.ember.text)),
      const SizedBox(height: 8),
      Text(message, style: TextStyle(fontSize: 14, height: 1.45, color: ctx.ember.muted)),
      const SizedBox(height: 20),
      EButton(confirm, kind: danger ? BtnKind.danger : BtnKind.ok, height: 52, onPressed: () => Navigator.of(ctx).pop(true)),
      const SizedBox(height: 4),
      EButton('Back', kind: BtnKind.ghost, height: 44, onPressed: () => Navigator.of(ctx).pop(false)),
    ]),
  );
  return ok == true;
}

/// Bottom sheet that loads and shows a base64 photo (receipt, report).
Future<void> showPhotoSheet(BuildContext context, {required String title, required Future<String?> Function() load}) {
  final future = load();
  return showEmberSheet<void>(context, (ctx) {
    final s = ctx.ember;
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Row(children: [
        Expanded(child: Text(title, style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: s.text))),
        IconButton(tooltip: 'Close', onPressed: () => Navigator.of(ctx).pop(), icon: Icon(Icons.close, color: s.muted)),
      ]),
      const SizedBox(height: 8),
      ConstrainedBox(
        constraints: BoxConstraints(maxHeight: MediaQuery.of(ctx).size.height * 0.6),
        child: FutureBuilder<String?>(
          future: future,
          builder: (c, snap) {
            if (snap.connectionState != ConnectionState.done) {
              return SizedBox(height: 200, child: Center(child: CircularProgressIndicator(color: s.accent)));
            }
            if (snap.hasError || snap.data == null || snap.data!.isEmpty) {
              return SizedBox(
                height: 120,
                child: Center(
                  child: Text(snap.hasError ? 'Couldn\'t load the photo.' : 'No photo was added.', style: TextStyle(color: s.muted)),
                ),
              );
            }
            Uint8List bytes;
            try {
              bytes = base64Decode(snap.data!);
            } catch (_) {
              return SizedBox(height: 120, child: Center(child: Text('This photo can\'t be shown.', style: TextStyle(color: s.muted))));
            }
            return ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: InteractiveViewer(child: Image.memory(bytes, fit: BoxFit.contain)),
            );
          },
        ),
      ),
    ]);
  });
}
