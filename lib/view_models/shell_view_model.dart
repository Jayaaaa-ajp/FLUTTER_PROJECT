import 'package:flutter/foundation.dart';

enum ShellTab { home, book, bookings, profile }

/// Which bottom tab is showing. Lets any screen jump to a tab,
/// e.g. "Go to My bookings" after paying.
class ShellViewModel extends ChangeNotifier {
  ShellTab tab = ShellTab.home;

  void go(ShellTab t) {
    if (t == tab) return;
    tab = t;
    notifyListeners();
  }
}
