import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../view_models/admin_lock_view_model.dart';
import '../../view_models/auth_view_model.dart';
import '../../core/ember_tokens.dart';
import '../../core/formatters.dart';
import '../widgets/ember_ui.dart';

/// Ember logo: clay square, gold ring, dots (from the design's SVG).
class EmberMark extends StatelessWidget {
  const EmberMark({super.key, this.size = 56});
  final double size;
  @override
  Widget build(BuildContext context) {
    final t = context.ember;
    return CustomPaint(size: Size.square(size), painter: _MarkPainter(t.primary, t.accent));
  }
}

class _MarkPainter extends CustomPainter {
  _MarkPainter(this.bg, this.fg);
  final Color bg;
  final Color fg;
  @override
  void paint(Canvas canvas, Size s) {
    final k = s.width / 96;
    canvas.drawRRect(RRect.fromRectAndRadius(Offset.zero & s, Radius.circular(24 * k)), Paint()..color = bg);
    canvas.drawCircle(Offset(48 * k, 48 * k), 26 * k,
        Paint()
          ..color = fg
          ..style = PaintingStyle.stroke
          ..strokeWidth = 5 * k);
    for (final o in const [Offset(48, 34), Offset(36, 44), Offset(60, 44), Offset(40, 58), Offset(56, 58), Offset(48, 48)]) {
      canvas.drawCircle(o * k, 3.5 * k, Paint()..color = fg);
    }
  }

  @override
  bool shouldRepaint(covariant _MarkPainter old) => old.bg != bg || old.fg != fg;
}

/// PIN dots + shake.
class PinDots extends StatelessWidget {
  const PinDots({super.key, required this.count, this.error = false, this.shakeTick = 0});
  final int count;
  final bool error;
  final int shakeTick;
  @override
  Widget build(BuildContext context) {
    final t = context.ember;
    return TweenAnimationBuilder<double>(
      key: ValueKey(shakeTick),
      tween: Tween(begin: shakeTick == 0 ? 0 : 1, end: 0),
      duration: const Duration(milliseconds: 400),
      builder: (_, v, child) => Transform.translate(
        offset: Offset(8 * v * ((v * 10).floor().isEven ? 1 : -1), 0),
        child: child,
      ),
      child: Semantics(
        label: '$count of 6 digits entered',
        child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
          for (var i = 0; i < 6; i++)
            Container(
              width: 16,
              height: 16,
              margin: const EdgeInsets.symmetric(horizontal: 8),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: i < count ? (error ? t.danger : t.accent) : Colors.transparent,
                border: Border.all(width: 2, color: i < count ? (error ? t.danger : t.accent) : t.faint),
              ),
            ),
        ]),
      ),
    );
  }
}

/// 3 × 4 keypad: cream round keys, delete key.
class PinPad extends StatelessWidget {
  const PinPad({super.key, required this.onDigit, required this.onDelete});
  final ValueChanged<String> onDigit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    const keys = ['1', '2', '3', '4', '5', '6', '7', '8', '9', '', '0', 'del'];
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: GridView.count(
        crossAxisCount: 3,
        shrinkWrap: true,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 1.45,
        physics: const NeverScrollableScrollPhysics(),
        children: [
          for (final k in keys)
            if (k.isEmpty)
              const SizedBox()
            else
              OnSurface(
                child: Builder(builder: (context) {
                  final s = context.ember;
                  final del = k == 'del';
                  return Material(
                    color: del ? Colors.transparent : s.card,
                    shape: const StadiumBorder(),
                    child: InkWell(
                      customBorder: const StadiumBorder(),
                      onTap: del ? onDelete : () => onDigit(k),
                      child: Center(
                        child: del
                            ? Icon(Icons.backspace_outlined, size: 26, color: context.ember.text, semanticLabel: 'Delete')
                            : Text(k, style: TextStyle(fontSize: 26, fontWeight: FontWeight.w500, color: s.text)),
                      ),
                    ),
                  );
                }),
              ),
        ],
      ),
    );
  }
}

/// Admin · PIN login.
class AdminPinView extends StatelessWidget {
  const AdminPinView({super.key, required this.onCreatePin});
  final VoidCallback onCreatePin;

  @override
  Widget build(BuildContext context) {
    final lock = context.watch<AdminLockViewModel>();
    final auth = context.read<AuthViewModel>();
    final t = context.ember;
    final cooldown = lock.stage == LockStage.cooldown;
    final noPin = lock.stage == LockStage.noPin;
    final msg = noPin
        ? 'Set up a PIN to continue.'
        : cooldown
            ? 'Locked'
            : lock.wrong
                ? 'Wrong PIN. ${lock.triesLeft} ${lock.triesLeft == 1 ? 'try' : 'tries'} left.'
                : 'Only the owner\'s registered phone can use this.';

    return EPage(
      body: lock.stage == LockStage.loading
          ? Center(child: CircularProgressIndicator(color: t.accent))
          : Padding(
              padding: const EdgeInsets.fromLTRB(24, 0, 24, 16),
              child: Column(children: [
                SizedBox(
                  height: 56,
                  child: Row(children: [
                    IconButton(
                      tooltip: 'Back to customer app',
                      onPressed: auth.openPlayerApp,
                      icon: Icon(Icons.chevron_left_rounded, size: 30, color: t.text),
                    ),
                    const Spacer(),
                    const AdminTag(),
                    const SizedBox(width: 10),
                    const ThemeToggle(),
                  ]),
                ),
                const SizedBox(height: 24),
                const EmberMark(size: 56),
                const SizedBox(height: 16),
                Text('Enter admin PIN', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700, color: t.text)),
                const SizedBox(height: 8),
                Text(msg,
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 14, color: lock.wrong || cooldown ? t.danger : t.muted)),
                const SizedBox(height: 32),
                PinDots(count: lock.entry.length, error: lock.wrong, shakeTick: lock.shakeTick),
                const SizedBox(height: 32),
                if (noPin)
                  ECard(
                    builder: (s) => Column(children: [
                      Text('No admin PIN is set on this phone yet.',
                          textAlign: TextAlign.center, style: TextStyle(fontSize: 14, color: s.muted)),
                      const SizedBox(height: 12),
                      EButton('Create admin PIN', height: 48, onPressed: onCreatePin),
                    ]),
                  )
                else if (cooldown)
                  ECard(
                    color: (s) => s.dangerSoft,
                    borderColor: (s) => s.dangerBorder,
                    builder: (s) => Column(children: [
                      Text(
                        'Too many wrong tries. Admin is locked for ${countdown(lock.cooldownLeft)} more.',
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 14, height: 1.45, color: s.text),
                      ),
                      const SizedBox(height: 12),
                      EButton('Reset PIN as the owner', kind: BtnKind.accentOutline, height: 48, onPressed: onCreatePin),
                    ]),
                  )
                else
                  PinPad(onDigit: lock.press, onDelete: lock.backspace),
                const Spacer(),
                Row(children: [
                  TextButton(
                    onPressed: onCreatePin,
                    child: Text('Forgot PIN?', style: TextStyle(color: t.accent, fontWeight: FontWeight.w600)),
                  ),
                  const Spacer(),
                  TextButton(
                    onPressed: auth.openPlayerApp,
                    child: Text('Customer login', style: TextStyle(color: t.muted)),
                  ),
                ]),
              ]),
            ),
    );
  }
}

/// Admin · Create PIN: confirm it's the owner → create → confirm → saved.
class CreatePinView extends StatefulWidget {
  const CreatePinView({super.key, required this.onDone});
  final VoidCallback onDone;

  @override
  State<CreatePinView> createState() => _CreatePinViewState();
}

class _CreatePinViewState extends State<CreatePinView> {
  int _step = 0;
  final _password = TextEditingController();
  String _pin = '';
  String _first = '';
  String? _msg;
  bool _bad = false;
  int _shake = 0;

  @override
  void dispose() {
    _password.dispose();
    super.dispose();
  }

  Future<void> _verify() async {
    final auth = context.read<AuthViewModel>();
    final ok = await auth.confirmOwner(password: auth.ownerHasPassword ? _password.text : null);
    if (!mounted) return;
    if (ok) {
      setState(() => _step = 1);
    } else {
      toast(context, auth.error);
    }
  }

  Future<void> _digit(String d) async {
    if (_pin.length >= 6) return;
    setState(() {
      _pin += d;
      _bad = false;
      _msg = null;
    });
    if (_pin.length < 6) return;
    if (_step == 1) {
      if (AdminLockViewModel.isWeak(_pin)) {
        setState(() {
          _bad = true;
          _shake++;
          _msg = 'That PIN is too easy to guess. Avoid repeats like 111111 or runs like 123456.';
          _pin = '';
        });
        return;
      }
      setState(() {
        _first = _pin;
        _pin = '';
        _step = 2;
      });
    } else {
      if (_pin == _first) {
        await context.read<AdminLockViewModel>().savePin(_pin);
        if (mounted) setState(() => _step = 3);
      } else {
        setState(() {
          _bad = true;
          _shake++;
          _msg = 'The PINs didn\'t match. Start again.';
          _pin = '';
          _first = '';
          _step = 1;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = context.ember;
    final auth = context.watch<AuthViewModel>();
    final email = auth.ownerEmail ?? '';
    final masked = email.contains('@') && email.indexOf('@') > 2
        ? '${email[0]}•••${email[email.indexOf('@') - 1]}${email.substring(email.indexOf('@'))}'
        : email;

    return EPage(
      body: Padding(
        padding: const EdgeInsets.fromLTRB(24, 0, 24, 16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          SizedBox(
            height: 56,
            child: Row(children: [
              IconButton(
                tooltip: 'Back',
                onPressed: widget.onDone,
                icon: Icon(Icons.chevron_left_rounded, size: 30, color: t.text),
              ),
              const Spacer(),
              Text(_step == 3 ? 'Done' : 'Step ${_step + 1} of 3', style: TextStyle(fontSize: 13, color: t.muted)),
            ]),
          ),
          Row(children: [
            for (var i = 0; i < 3; i++)
              Expanded(
                child: Container(
                  height: 4,
                  margin: EdgeInsets.only(right: i < 2 ? 6 : 0),
                  decoration: BoxDecoration(
                    color: i <= _step.clamp(0, 2) ? t.accent : t.border,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
          ]),
          const SizedBox(height: 24),
          if (_step == 0) ...[
            ECard(
              padding: const EdgeInsets.all(14),
              radius: 16,
              child: Builder(builder: (c) => Icon(Icons.mail_outline, color: c.ember.accent, size: 26)),
            ).sized(56),
            const SizedBox(height: 24),
            Text('Confirm it\'s the owner',
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.w700, height: 1.3, color: t.text)),
            const SizedBox(height: 8),
            Text.rich(
              TextSpan(style: TextStyle(fontSize: 15, height: 1.45, color: t.muted), children: [
                TextSpan(
                    text: auth.ownerHasPassword
                        ? 'Enter the password for the owner account '
                        : 'Sign in again with Google for the owner account '),
                TextSpan(text: masked, style: TextStyle(color: t.text)),
                const TextSpan(text: '. Only the owner can create or reset the admin PIN.'),
              ]),
            ),
            const SizedBox(height: 24),
            if (auth.ownerHasPassword)
              TextField(
                controller: _password,
                obscureText: true,
                autofocus: true,
                onSubmitted: (_) => _verify(),
                style: TextStyle(color: t.surface.text, fontSize: 16),
                decoration: InputDecoration(
                  labelText: 'Owner password',
                  filled: true,
                  fillColor: t.surface.card,
                  labelStyle: TextStyle(color: t.surface.muted),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
                  enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14), borderSide: BorderSide(color: t.surface.border)),
                  focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14), borderSide: BorderSide(color: t.surface.accent)),
                ),
              ),
            const Spacer(),
            EButton(auth.ownerHasPassword ? 'Verify' : 'Continue with Google',
                busy: auth.busy, onPressed: _verify),
          ] else if (_step == 1 || _step == 2) ...[
            Text(_step == 2 ? 'Type the PIN again' : 'Create a 6-digit admin PIN',
                textAlign: TextAlign.center, style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700, color: t.text)),
            const SizedBox(height: 8),
            SizedBox(
              height: 40,
              child: Text(
                _msg ?? (_step == 2 ? 'Just to make sure.' : 'You\'ll use this instead of a password.'),
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 14, height: 1.4, color: _bad ? t.danger : t.muted),
              ),
            ),
            const SizedBox(height: 16),
            PinDots(count: _pin.length, error: _bad, shakeTick: _shake),
            const SizedBox(height: 32),
            PinPad(
              onDigit: _digit,
              onDelete: () => setState(() => _pin = _pin.isEmpty ? '' : _pin.substring(0, _pin.length - 1)),
            ),
          ] else ...[
            const Spacer(),
            Center(
              child: Container(
                width: 88,
                height: 88,
                decoration: BoxDecoration(color: t.accent, shape: BoxShape.circle),
                child: Icon(Icons.check_rounded, size: 44, color: t.onAccent),
              ),
            ),
            const SizedBox(height: 16),
            Text('Admin PIN saved',
                textAlign: TextAlign.center, style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700, color: t.text)),
            const SizedBox(height: 8),
            Text(
              'Use it to open the admin app on this phone. Don\'t share it with staff who shouldn\'t change prices or refunds.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 15, height: 1.45, color: t.muted),
            ),
            const Spacer(),
            EButton('Go to admin login', onPressed: widget.onDone),
          ],
        ]),
      ),
    );
  }
}

extension on Widget {
  Widget sized(double s) => Align(alignment: Alignment.centerLeft, child: SizedBox(width: s, height: s, child: this));
}
