import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../view_models/booking_flow_view_model.dart';
import '../../view_models/bookings_view_model.dart';
import '../../view_models/catalog_view_model.dart';
import '../../view_models/notifications_view_model.dart';
import '../../view_models/shell_view_model.dart';
import '../../models/court.dart';
import 'select_slot_view.dart';

/// Opens step 1 with a fresh [BookingFlowViewModel] for this attempt.
void startBooking(BuildContext context, Court court, {DateTime? date}) {
  final flow = context.read<CatalogViewModel>().newBookingFlow(court, date: date);
  Navigator.of(context)
      .push(MaterialPageRoute(
        builder: (_) => ChangeNotifierProvider<BookingFlowViewModel>.value(value: flow, child: const SelectSlotView()),
      ))
      .whenComplete(() async {
    await flow.releaseHold(reload: false);
    flow.dispose();
  });
}

/// Pushes the next step, sharing the same flow ViewModel.
Future<T?> pushFlowStep<T>(BuildContext context, Widget view, {bool replace = false}) {
  final flow = context.read<BookingFlowViewModel>();
  final route = MaterialPageRoute<T>(
    builder: (_) => ChangeNotifierProvider<BookingFlowViewModel>.value(value: flow, child: view),
  );
  return replace ? Navigator.of(context).pushReplacement(route) : Navigator.of(context).push<T>(route);
}

/// Leaves the flow, refreshes data and opens a tab.
void finishFlow(BuildContext context, ShellTab tab) {
  context.read<BookingsViewModel>().load();
  context.read<NotificationsViewModel>().load();
  final catalog = context.read<CatalogViewModel>();
  catalog.refreshDay(catalog.homeDate);
  context.read<ShellViewModel>().go(tab);
  Navigator.of(context).popUntil((r) => r.isFirst);
}
