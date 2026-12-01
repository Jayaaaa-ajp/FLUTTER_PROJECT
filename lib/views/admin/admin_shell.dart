import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../view_models/admin_view_model.dart';
import 'admin_bookings_view.dart';
import '../widgets/ember_ui.dart';
import 'dashboard_view.dart';
import 'more_view.dart';
import 'schedule_view.dart';

/// Owner tabs: Dashboard · Schedule · Bookings · More.
class AdminShell extends StatelessWidget {
  const AdminShell({super.key, required this.onChangePin});
  final VoidCallback onChangePin;

  @override
  Widget build(BuildContext context) {
    final a = context.watch<AdminViewModel>();
    return EPage(
      body: IndexedStack(
        index: a.tab.index,
        children: [
          const DashboardView(),
          const ScheduleView(),
          const AdminBookingsView(),
          MoreView(onChangePin: onChangePin),
        ],
      ),
      nav: AdminNav(index: a.tab.index, onTap: (i) => a.go(AdminTab.values[i]), moreBadge: a.needsAttention),
    );
  }
}

/// Push an admin page on the admin navigator.
Future<T?> openAdmin<T>(BuildContext context, Widget page) =>
    Navigator.of(context).push<T>(MaterialPageRoute(builder: (_) => page));
