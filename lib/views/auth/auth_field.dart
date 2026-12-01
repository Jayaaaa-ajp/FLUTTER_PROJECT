import 'package:flutter/material.dart';

import '../../core/ember_tokens.dart';

/// Labelled 52px input from the design (cream field, optional icon, +63
/// prefix, password eye).
class AuthField extends StatefulWidget {
  const AuthField({
    super.key,
    required this.label,
    required this.controller,
    this.icon,
    this.prefixText,
    this.password = false,
    this.keyboard,
    this.autofill,
    this.validator,
    this.hint,
    this.enabled = true,
    this.onSubmitted,
  });
  final String label;
  final TextEditingController controller;
  final IconData? icon;
  final String? prefixText;
  final bool password;
  final TextInputType? keyboard;
  final Iterable<String>? autofill;
  final String? Function(String?)? validator;
  final String? hint;
  final bool enabled;
  final ValueChanged<String>? onSubmitted;

  @override
  State<AuthField> createState() => _AuthFieldState();
}

class _AuthFieldState extends State<AuthField> {
  bool _hide = true;

  @override
  Widget build(BuildContext context) {
    final t = context.ember;
    final s = t.surface;
    OutlineInputBorder b(Color c) => OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide(color: c));
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(widget.label, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: t.text)),
      const SizedBox(height: 8),
      TextFormField(
        controller: widget.controller,
        obscureText: widget.password && _hide,
        keyboardType: widget.keyboard,
        autofillHints: widget.autofill,
        validator: widget.validator,
        enabled: widget.enabled,
        onFieldSubmitted: widget.onSubmitted,
        style: TextStyle(fontSize: 16, color: widget.enabled ? s.text : s.muted),
        cursorColor: s.accent,
        decoration: InputDecoration(
          hintText: widget.hint,
          hintStyle: TextStyle(color: s.muted2),
          filled: true,
          fillColor: s.card,
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          prefixIcon: widget.prefixText != null
              ? Container(
                  width: 64,
                  margin: const EdgeInsets.only(right: 12),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(border: Border(right: BorderSide(color: s.border))),
                  child: Text(widget.prefixText!, style: TextStyle(fontSize: 16, color: s.muted)),
                )
              : widget.icon == null
                  ? null
                  : Icon(widget.icon, color: s.muted),
          suffixIcon: widget.password
              ? IconButton(
                  tooltip: _hide ? 'Show password' : 'Hide password',
                  onPressed: () => setState(() => _hide = !_hide),
                  icon: Icon(_hide ? Icons.visibility_outlined : Icons.visibility_off_outlined, color: s.muted),
                )
              : null,
          border: b(s.border),
          enabledBorder: b(s.border),
          disabledBorder: b(s.border),
          focusedBorder: b(s.accent),
          errorBorder: b(s.danger),
          focusedErrorBorder: b(s.danger),
          errorStyle: TextStyle(color: t.danger),
        ),
      ),
    ]);
  }
}
