import 'package:flutter/foundation.dart';

import '../core/formatters.dart';
import '../models/app_user.dart';
import '../models/availability.dart';
import '../models/court.dart';
import '../models/pricing.dart';
import '../data/repositories/ember_repository.dart';
import 'booking_flow_view_model.dart';

/// Courts, prices and open slots for Home and the Book tab.
class CatalogViewModel extends ChangeNotifier {
  CatalogViewModel(this._repo);
  final EmberRepository _repo;

  /// A fresh ViewModel for one booking attempt (pick time → review → pay).
  BookingFlowViewModel newBookingFlow(Court court, {DateTime? date}) =>
      BookingFlowViewModel(repo: _repo, pricing: pricing, courts: courts, court: court, date: date);

  Pricing pricing = Pricing.fallback;
  List<Court> courts = const [];
  Announcement? announcement;

  /// Selected day on Home's "Open slots": 0 = today, 1 = tomorrow.
  int homeDayOffset = 0;
  final Map<DateTime, DayAvailability> _days = {};

  bool loading = false;
  String? error;

  DateTime get homeDate => dateOnly(DateTime.now()).add(Duration(days: homeDayOffset));
  DayAvailability? dayFor(DateTime date) => _days[dateOnly(date)];

  Future<void> load() async {
    loading = true;
    error = null;
    notifyListeners();
    try {
      final results = await Future.wait([
        _repo.getPricing(),
        _repo.listCourts(),
        _repo.latestAnnouncement(),
        _repo.dayAvailability(homeDate),
      ]);
      pricing = results[0] as Pricing;
      courts = results[1] as List<Court>;
      announcement = results[2] as Announcement?;
      _days[homeDate] = results[3] as DayAvailability;
    } catch (e) {
      error = '$e';
    } finally {
      loading = false;
      notifyListeners();
    }
  }

  Future<void> setHomeDay(int offset) async {
    homeDayOffset = offset;
    notifyListeners();
    await refreshDay(homeDate);
  }

  Future<void> refreshDay(DateTime date) async {
    try {
      _days[dateOnly(date)] = await _repo.dayAvailability(dateOnly(date));
      notifyListeners();
    } catch (e) {
      error = '$e';
      notifyListeners();
    }
  }
}
