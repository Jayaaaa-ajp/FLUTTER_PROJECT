import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Light / Dark mode switch from the Ember Mobile design (More and PIN screens).
/// Remembered on this phone.
class ThemeViewModel extends ChangeNotifier {
  ThemeViewModel() {
    _load();
  }

  static const _key = 'ember_theme';
  bool dark = false;

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    dark = prefs.getString(_key) == 'dark';
    notifyListeners();
  }

  Future<void> toggle() async {
    dark = !dark;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_key, dark ? 'dark' : 'light');
  }
}
