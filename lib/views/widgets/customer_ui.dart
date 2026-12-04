import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../../core/ember_tokens.dart';
import '../../core/formatters.dart';
import 'ember_ui.dart';

/// Pickleball court drawing from the design (booked-colour court, lines,
/// gold net). [mini] is the 56px Home tile.
class CourtArt extends StatelessWidget {
  const CourtArt({super.key, this.height = 160, this.mini = false, this.badge});
  final double height;
  final bool mini;
  final String? badge;

  @override
  Widget build(BuildContext context) {
    final s = context.ember.surface;
    final art = Container(
      height: height,
      width: mini ? height : double.infinity,
      decoration: BoxDecoration(
        color: s.booked,
        borderRadius: BorderRadius.circular(mini ? 14 : 0),
        border: mini ? Border.all(color: s.disabled, width: 2) : null,
      ),
      padding: EdgeInsets.all(mini ? 6 : 18),
      child: CustomPaint(painter: _CourtPainter(line: s.text, net: s.accent, mini: mini), size: Size.infinite),
    );
    if (badge == null) return art;
    return Stack(children: [
      art,
      Positioned(
        left: 12,
        top: 12,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(color: s.card, borderRadius: BorderRadius.circular(999)),
          child: Text(badge!, style: TextStyle(color: s.accent, fontWeight: FontWeight.w700, fontSize: 12)),
        ),
      ),
    ]);
  }
}

class _CourtPainter extends CustomPainter {
  _CourtPainter({required this.line, required this.net, required this.mini});
  final Color line;
  final Color net;
  final bool mini;

  @override
  void paint(Canvas canvas, Size s) {
    final p = Paint()
      ..color = line
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;
    canvas.drawRect(Offset.zero & s, p);
    final n = Paint()
      ..color = net
      ..strokeWidth = mini ? 1.5 : 3;
    if (mini) {
      canvas.drawLine(Offset(0, s.height / 2), Offset(s.width, s.height / 2), n);
      return;
    }
    final k1 = s.width * 0.34, k2 = s.width * 0.66;
    canvas.drawLine(Offset(k1, 0), Offset(k1, s.height), p);
    canvas.drawLine(Offset(k2, 0), Offset(k2, s.height), p);
    canvas.drawLine(Offset(0, s.height / 2), Offset(k1, s.height / 2), p);
    canvas.drawLine(Offset(k2, s.height / 2), Offset(s.width, s.height / 2), p);
    canvas.drawLine(Offset(s.width / 2, -6), Offset(s.width / 2, s.height + 6), n);
  }

  @override
  bool shouldRepaint(covariant _CourtPainter o) => o.line != line || o.net != net;
}

/// Cream booking-pass header: QR + code + "Show at the front desk".
class QrPass extends StatelessWidget {
  const QrPass({super.key, required this.code, this.big = false});
  final String code;
  final bool big;

  @override
  Widget build(BuildContext context) {
    const ink = Color(0xFF121417);
    const muted = Color(0xFF475569);
    final qr = Container(
      color: Colors.white,
      padding: const EdgeInsets.all(6),
      child: QrImageView(data: code, size: big ? 168 : 112, padding: EdgeInsets.zero, backgroundColor: Colors.white),
    );
    final text = Column(
      crossAxisAlignment: big ? CrossAxisAlignment.center : CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (!big) const Text('Booking code', style: TextStyle(fontSize: 13, color: muted)),
        if (!big) const SizedBox(height: 4),
        Text(code, style: TextStyle(fontSize: big ? 20 : 16, fontWeight: FontWeight.w700, letterSpacing: 1.4, color: ink)),
        const SizedBox(height: 6),
        Text(big ? 'Show this at the front desk' : 'Show at the front desk', style: const TextStyle(fontSize: 13, color: muted)),
      ],
    );
    return Container(
      color: const Color(0xFFF1F5F9),
      padding: const EdgeInsets.all(20),
      child: big
          ? Column(children: [qr, const SizedBox(height: 14), text])
          : Row(children: [qr, const SizedBox(width: 16), Expanded(child: text)]),
    );
  }
}

/// Big round icon used on success / error / empty screens.
class RoundIcon extends StatelessWidget {
  const RoundIcon(this.icon, {super.key, this.size = 88, this.filled = true, this.danger = false});
  final IconData icon;
  final double size;
  final bool filled;
  final bool danger;
  @override
  Widget build(BuildContext context) {
    final t = context.ember;
    final s = t.surface;
    final bg = danger ? s.dangerSoft : (filled ? t.accent : s.card);
    final fg = danger ? s.danger : (filled ? t.onAccent : s.accent);
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: bg,
        shape: BoxShape.circle,
        border: filled && !danger ? null : Border.all(color: danger ? s.dangerBorder : s.border),
      ),
      child: Icon(icon, color: fg, size: size * 0.45),
    );
  }
}

/// Full-screen outcome: Booking moved, Report sent, Payment didn't go through…
class ResultScreen extends StatelessWidget {
  const ResultScreen({
    super.key,
    required this.icon,
    required this.title,
    required this.message,
    required this.primary,
    required this.onPrimary,
    this.secondary,
    this.onSecondary,
    this.filled = true,
    this.danger = false,
    this.extra,
  });
  final IconData icon;
  final String title;
  final String message;
  final String primary;
  final VoidCallback onPrimary;
  final String? secondary;
  final VoidCallback? onSecondary;
  final bool filled;
  final bool danger;
  final Widget? extra;

  @override
  Widget build(BuildContext context) {
    final t = context.ember;
    return PopScope(
      canPop: false,
      child: EPage(
        body: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(children: [
            const Spacer(),
            RoundIcon(icon, filled: filled, danger: danger),
            const SizedBox(height: 16),
            Text(title, textAlign: TextAlign.center, style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700, color: t.text)),
            const SizedBox(height: 8),
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 320),
              child: Text(message, textAlign: TextAlign.center, style: TextStyle(fontSize: 15, height: 1.45, color: t.muted)),
            ),
            if (extra != null) ...[const SizedBox(height: 24), extra!],
            const Spacer(flex: 2),
            EButton(primary, onPressed: onPrimary),
            if (secondary != null) ...[
              const SizedBox(height: 8),
              EButton(secondary!, kind: BtnKind.outline, height: 48, onPressed: onSecondary),
            ],
          ]),
        ),
      ),
    );
  }
}

/// "Slot held for you. Pay within 9:58"
class HoldBanner extends StatelessWidget {
  const HoldBanner({super.key, required this.left, required this.expired});
  final Duration left;
  final bool expired;
  @override
  Widget build(BuildContext context) => ECard(
        radius: 14,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        color: (s) => expired ? s.dangerSoft : s.accentSoft,
        borderColor: (s) => expired ? s.dangerBorder : s.accentBorder,
        builder: (s) => Row(children: [
          Icon(expired ? Icons.timer_off_outlined : Icons.schedule, color: expired ? s.danger : s.accent),
          const SizedBox(width: 12),
          Expanded(
            child: expired
                ? Text('Your hold ran out. The hours are open to others again.', style: TextStyle(fontSize: 14, color: s.text))
                : Text.rich(TextSpan(style: TextStyle(fontSize: 14, height: 1.4, color: s.text), children: [
                    const TextSpan(text: 'Slot held for you. Pay within '),
                    TextSpan(text: countdown(left), style: TextStyle(fontWeight: FontWeight.w700, color: s.accent)),
                  ])),
          ),
        ]),
      );
}

/// − n + stepper row inside a card (Players, Paddle rental, heads).
class CounterRow extends StatelessWidget {
  const CounterRow({
    super.key,
    required this.title,
    required this.sub,
    required this.value,
    required this.min,
    required this.max,
    required this.onChanged,
    this.last = false,
  });
  final String title;
  final String sub;
  final int value;
  final int min;
  final int max;
  final ValueChanged<int> onChanged;
  final bool last;

  @override
  Widget build(BuildContext context) {
    final s = context.ember;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(border: last ? null : Border(bottom: BorderSide(color: s.border))),
      child: Row(children: [
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(title, style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: s.text)),
            const SizedBox(height: 2),
            Text(sub, style: TextStyle(fontSize: 13, color: s.muted)),
          ]),
        ),
        ValueStepper(
          value: '$value',
          width: 32,
          onMinus: value > min ? () => onChanged(value - 1) : null,
          onPlus: value < max ? () => onChanged(value + 1) : null,
        ),
      ]),
    );
  }
}

/// Picks a photo (receipt or report screenshot), shrinks it and returns
/// base64 JPEG + a display name. Null if cancelled.
Future<({String base64, String name})?> pickPhoto(BuildContext context, {ImageSource source = ImageSource.gallery}) async {
  try {
    final x = await ImagePicker().pickImage(source: source, maxWidth: 1080, maxHeight: 1600, imageQuality: 60);
    if (x == null) return null;
    final bytes = await x.readAsBytes();
    if (bytes.length > 900 * 1024) {
      if (context.mounted) toast(context, 'That photo is too large. Try a screenshot instead.');
      return null;
    }
    return (base64: base64Encode(bytes), name: x.name);
  } catch (e) {
    if (context.mounted) toast(context, 'Couldn\'t open your photos. Check the app\'s photo permission.');
    return null;
  }
}

/// Dashed "Upload photo" box, or the picked-file card with Remove.
class PhotoPickerBox extends StatelessWidget {
  const PhotoPickerBox({
    super.key,
    required this.fileName,
    required this.onPick,
    required this.onRemove,
    this.label = 'Upload photo',
    this.addedLabel = 'Receipt added',
  });
  final String? fileName;
  final VoidCallback onPick;
  final VoidCallback onRemove;
  final String label;
  final String addedLabel;

  @override
  Widget build(BuildContext context) {
    final t = context.ember;
    if (fileName == null) {
      return InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onPick,
        child: CustomPaint(
          painter: _DashedBorder(t.faint),
          child: SizedBox(
            height: 72,
            child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
              Icon(Icons.add_photo_alternate_outlined, color: t.text),
              const SizedBox(width: 10),
              Text(label, style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: t.text)),
            ]),
          ),
        ),
      );
    }
    return ECard(
      padding: const EdgeInsets.all(12),
      borderColor: (s) => s.accent,
      builder: (s) => Row(children: [
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(color: s.track, borderRadius: BorderRadius.circular(10)),
          child: Icon(Icons.image_outlined, color: s.accent),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(fileName!, maxLines: 1, overflow: TextOverflow.ellipsis,
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: s.text)),
            const SizedBox(height: 2),
            Text(addedLabel, style: TextStyle(fontSize: 12, color: s.accent)),
          ]),
        ),
        IconButton(tooltip: 'Remove', onPressed: onRemove, icon: Icon(Icons.close, color: s.muted)),
      ]),
    );
  }
}

class _DashedBorder extends CustomPainter {
  _DashedBorder(this.color);
  final Color color;
  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;
    final path = Path()..addRRect(RRect.fromRectAndRadius(Offset.zero & size, const Radius.circular(16)));
    for (final m in path.computeMetrics()) {
      for (double d = 0; d < m.length; d += 10) {
        canvas.drawPath(m.extractPath(d, d + 6), p);
      }
    }
  }

  @override
  bool shouldRepaint(covariant _DashedBorder o) => o.color != color;
}

/// Small icon + muted text line (policy notes).
class NoteLine extends StatelessWidget {
  const NoteLine(this.text, {super.key, this.icon = Icons.info_outline});
  final String text;
  final IconData icon;
  @override
  Widget build(BuildContext context) {
    final t = context.ember;
    return Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Icon(icon, size: 18, color: t.accent),
      const SizedBox(width: 12),
      Expanded(child: Text(text, style: TextStyle(fontSize: 13, height: 1.45, color: t.muted))),
    ]);
  }
}

/// Icon + text row inside a card (date, time, players).
class IconLine extends StatelessWidget {
  const IconLine(this.icon, this.text, {super.key});
  final IconData icon;
  final String text;
  @override
  Widget build(BuildContext context) {
    final t = context.ember;
    return Row(children: [
      Icon(icon, size: 20, color: t.muted),
      const SizedBox(width: 12),
      Expanded(child: Text(text, style: TextStyle(fontSize: 15, color: t.text))),
    ]);
  }
}

/// Square checkbox + label (Terms, Privacy consent).
class CheckRow extends StatelessWidget {
  const CheckRow({super.key, required this.value, required this.onChanged, required this.label});
  final bool value;
  final ValueChanged<bool> onChanged;
  final String label;
  @override
  Widget build(BuildContext context) {
    final t = context.ember;
    return Semantics(
      checked: value,
      child: InkWell(
        onTap: () => onChanged(!value),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                color: value ? t.accent : Colors.transparent,
                borderRadius: BorderRadius.circular(6),
                border: Border.all(color: value ? t.accent : t.muted2, width: 1.5),
              ),
              child: value ? Icon(Icons.check, size: 16, color: t.onAccent) : null,
            ),
            const SizedBox(width: 12),
            Expanded(child: Text(label, style: TextStyle(fontSize: 14, height: 1.45, color: t.text))),
          ]),
        ),
      ),
    );
  }
}

/// Design's pill switch (Keep me logged in, notification toggles).
class EmberSwitch extends StatelessWidget {
  const EmberSwitch({super.key, required this.value, required this.onChanged});
  final bool value;
  final ValueChanged<bool>? onChanged;
  @override
  Widget build(BuildContext context) {
    final t = context.ember;
    return Semantics(
      toggled: value,
      child: GestureDetector(
        onTap: onChanged == null ? null : () => onChanged!(!value),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          width: 44,
          height: 26,
          padding: const EdgeInsets.all(3),
          alignment: value ? Alignment.centerRight : Alignment.centerLeft,
          decoration: BoxDecoration(color: value ? t.accent : t.border, borderRadius: BorderRadius.circular(13)),
          child: Container(
            width: 20,
            height: 20,
            decoration: BoxDecoration(color: value ? t.surface.bg : t.muted, shape: BoxShape.circle),
          ),
        ),
      ),
    );
  }
}

/// Grey loading placeholder block.
class Skeleton extends StatelessWidget {
  const Skeleton({super.key, this.height = 16, this.width, this.radius = 8});
  final double height;
  final double? width;
  final double radius;
  @override
  Widget build(BuildContext context) => Container(
        height: height,
        width: width,
        decoration: BoxDecoration(color: context.ember.track, borderRadius: BorderRadius.circular(radius)),
      );
}

/// Empty / no-results block with an icon, text and optional button.
class EmptyBlock extends StatelessWidget {
  const EmptyBlock({super.key, required this.icon, required this.title, required this.message, this.action, this.onAction, this.outline = false});
  final IconData icon;
  final String title;
  final String message;
  final String? action;
  final VoidCallback? onAction;
  final bool outline;
  @override
  Widget build(BuildContext context) {
    final t = context.ember;
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 24),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          RoundIcon(icon, filled: false, size: 96),
          const SizedBox(height: 20),
          Text(title, textAlign: TextAlign.center, style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: t.text)),
          const SizedBox(height: 8),
          Text(message, textAlign: TextAlign.center, style: TextStyle(fontSize: 15, height: 1.45, color: t.muted)),
          if (action != null) ...[
            const SizedBox(height: 20),
            EButton(action!, kind: outline ? BtnKind.outline : BtnKind.ok, expand: false, icon: outline ? null : Icons.add, onPressed: onAction),
          ],
        ]),
      ),
    );
  }
}

/// Shown instead of the QR pass while the owner checks the payment.
/// The hours are already reserved for the player.
class PendingApprovalCard extends StatelessWidget {
  const PendingApprovalCard({super.key, required this.code, this.big = false});
  final String code;
  final bool big;

  @override
  Widget build(BuildContext context) {
    final s = context.ember.surface;
    return Container(
      color: s.accentSoft,
      padding: EdgeInsets.all(big ? 24 : 20),
      child: Column(crossAxisAlignment: big ? CrossAxisAlignment.center : CrossAxisAlignment.start, children: [
        Row(mainAxisSize: big ? MainAxisSize.min : MainAxisSize.max, children: [
          Icon(Icons.hourglass_top_rounded, color: s.accentStrong, size: big ? 28 : 22),
          const SizedBox(width: 10),
          Flexible(
            child: Text("Waiting for Pickleball App's approval",
                style: TextStyle(fontSize: big ? 18 : 16, fontWeight: FontWeight.w700, color: s.accentStrong)),
          ),
        ]),
        const SizedBox(height: 10),
        Text(
          "Your time is reserved, so no one else can book it. Pickleball App is checking your receipt. "
          "Your QR pass appears here once it's approved, and you'll get a notification.",
          textAlign: big ? TextAlign.center : TextAlign.start,
          style: TextStyle(fontSize: 14, height: 1.45, color: s.text2),
        ),
        const SizedBox(height: 10),
        Text('Booking code · $code', style: TextStyle(fontSize: 13, letterSpacing: 0.6, color: s.muted)),
      ]),
    );
  }
}
