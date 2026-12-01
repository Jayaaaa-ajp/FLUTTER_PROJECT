import 'package:flutter/foundation.dart';

import '../models/app_user.dart';
import '../data/repositories/ember_repository.dart';

class NotificationsViewModel extends ChangeNotifier {
  NotificationsViewModel(this._repo);
  final EmberRepository _repo;

  List<AppNotification> items = const [];
  bool loading = false;
  String? error;

  int get unread => items.where((n) => !n.read).length;

  Future<void> load() async {
    loading = true;
    error = null;
    notifyListeners();
    try {
      items = await _repo.myNotifications();
    } catch (e) {
      error = '$e';
    } finally {
      loading = false;
      notifyListeners();
    }
  }

  Future<void> markAllRead() async {
    try {
      await _repo.markAllNotificationsRead();
      await load();
    } catch (e) {
      error = '$e';
      notifyListeners();
    }
  }
}
