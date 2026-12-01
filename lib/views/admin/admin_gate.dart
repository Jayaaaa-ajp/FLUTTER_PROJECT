import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../view_models/admin_view_model.dart';
import '../../view_models/admin_lock_view_model.dart';
import '../../view_models/auth_view_model.dart';
import '../../view_models/theme_view_model.dart';
import '../../core/ember_tokens.dart';
import 'admin_pin_view.dart';
import 'admin_shell.dart';

/// Entry to the owner app: PIN first, then the admin tabs.
///
/// The admin app runs in its own navigator inside the Ember Mobile theme, so
/// every admin page, sheet and dialog uses the design tokens, and locking
/// removes all open admin pages at once.
class AdminGate extends StatefulWidget {
  const AdminGate({super.key});

  @override
  State<AdminGate> createState() => _AdminGateState();
}

class _AdminGateState extends State<AdminGate> {
  final _nav = GlobalKey<NavigatorState>();
  bool _creating = false;
  LockStage? _last;

  @override
  void initState() {
    super.initState();
    final uid = context.read<AuthViewModel>().user?.id;
    if (uid != null) context.read<AdminLockViewModel>().attach(uid);
  }

  @override
  Widget build(BuildContext context) {
    final lock = context.watch<AdminLockViewModel>();
    final dark = context.watch<ThemeViewModel>().dark;

    if (_last != LockStage.unlocked && lock.stage == LockStage.unlocked) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) context.read<AdminViewModel>().loadAll();
      });
    }
    _last = lock.stage;

    final Widget child;
    if (_creating) {
      child = CreatePinView(onDone: () => setState(() => _creating = false));
    } else if (lock.stage == LockStage.unlocked) {
      child = NavigatorPopHandler(
        onPopWithResult: (_) => _nav.currentState?.maybePop(),
        child: Navigator(
          key: _nav,
          onGenerateRoute: (_) => MaterialPageRoute(builder: (_) => AdminShell(onChangePin: _changePin)),
        ),
      );
    } else {
      child = AdminPinView(onCreatePin: () => setState(() => _creating = true));
    }

    return Theme(
      data: EmberTokens.theme(dark: dark),
      child: AnimatedSwitcher(duration: const Duration(milliseconds: 200), child: child),
    );
  }

  void _changePin() {
    context.read<AdminLockViewModel>().lock();
    setState(() => _creating = true);
  }
}
