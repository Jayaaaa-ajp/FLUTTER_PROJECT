import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../view_models/auth_view_model.dart';
import '../../view_models/bookings_view_model.dart';
import '../../view_models/catalog_view_model.dart';
import '../../view_models/help_view_model.dart';
import '../../view_models/notifications_view_model.dart';
import '../../view_models/shell_view_model.dart';
import '../booking/courts_view.dart';
import '../bookings/my_bookings_view.dart';
import '../profile/profile_view.dart';
import '../widgets/ember_ui.dart';
import 'home_view.dart';

/// Customer tabs: Home · Book · Bookings · Profile.
class ShellView extends StatefulWidget {
  const ShellView({super.key});
  @override
  State<ShellView> createState() => _ShellViewState();
}

class _ShellViewState extends State<ShellView> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      refreshAll(context);
      final auth = context.read<AuthViewModel>();
      if (auth.notice != null) {
        toast(context, auth.notice);
        auth.clearNotice();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final shell = context.watch<ShellViewModel>();
    final unread = context.watch<NotificationsViewModel>().unread;
    return EPage(
      body: IndexedStack(
        index: shell.tab.index,
        children: const [HomeView(), CourtsView(), MyBookingsView(), ProfileView()],
      ),
      nav: AdminNav(
        items: AdminNav.customerItems,
        index: shell.tab.index,
        onTap: (i) => shell.go(ShellTab.values[i]),
        moreBadge: unread > 0,
      ),
    );
  }
}

Future<void> refreshAll(BuildContext context) => Future.wait([
      context.read<CatalogViewModel>().load(),
      context.read<BookingsViewModel>().load(),
      context.read<NotificationsViewModel>().load(),
      context.read<HelpViewModel>().loadQueue(),
    ]);
