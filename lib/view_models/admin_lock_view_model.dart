import 'dart:async';
import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:flutter/widgets.dart';
import 'package:shared_preferences/shared_preferences.dart';

enum LockStage { loading, noPin, enter, cooldown, unlocked }

/// The owner's 6-digit admin PIN, as in the design:
/// * created on this phone only (stored hashed, never sent anywhere);
/// * 5 wrong tries lock admin for 5 minutes;
/// * creating or resetting it first confirms it's the owner;
/// * auto-locks after 5 minutes idle or in the background.
///
/// The PIN is a second lock on the owner's phone. Real authority comes from
/// the owner claim on the Firebase account, which the server checks.
class AdminLockViewModel extends ChangeNotifier with WidgetsBindingObserver {
  AdminLockViewModel() {
    WidgetsBinding.instance.addObserver(this);
  }

  static const pinLength = 6;
  static const maxTries = 5;
  static const cooldown = Duration(minutes: 5);
  static const idleLimit = Duration(minutes: 5);

  String? _uid;
  String get uid => _uid ?? '';

  LockStage stage = LockStage.loading;
  String entry = '';
  int tries = 0;
  bool wrong = false;
  int shakeTick = 0;
  DateTime? lockedUntil;

  Timer? _idle;
  Timer? _cooldownTimer;
  DateTime? _pausedAt;

  String get _hashKey => 'admin_pin_$uid';
  String get _saltKey => 'admin_salt_$uid';
  String get _triesKey => 'admin_tries_$uid';
  String get _untilKey => 'admin_until_$uid';

  int get triesLeft => maxTries - tries;

  /// Loads this owner's PIN state. Always starts locked.
  Future<void> attach(String ownerUid) async {
    if (_uid == ownerUid && stage != LockStage.loading) return;
    _uid = ownerUid;
    stage = LockStage.loading;
    entry = '';
    _idle?.cancel();
    final prefs = await SharedPreferences.getInstance();
    tries = prefs.getInt(_triesKey) ?? 0;
    final until = prefs.getInt(_untilKey);
    lockedUntil = until == null ? null : DateTime.fromMillisecondsSinceEpoch(until);
    if (prefs.getString(_hashKey) == null) {
      stage = LockStage.noPin;
    } else if (lockedUntil != null && lockedUntil!.isAfter(DateTime.now())) {
      _startCooldown();
    } else {
      stage = LockStage.enter;
    }
    notifyListeners();
  }

  void detach() {
    _uid = null;
    _idle?.cancel();
    _cooldownTimer?.cancel();
    stage = LockStage.loading;
    entry = '';
    notifyListeners();
  }

  // ---------- entering the PIN ----------

  void press(String digit) {
    if (stage != LockStage.enter || entry.length >= pinLength) return;
    entry += digit;
    wrong = false;
    notifyListeners();
    if (entry.length == pinLength) _check();
  }

  void backspace() {
    if (entry.isEmpty) return;
    entry = entry.substring(0, entry.length - 1);
    wrong = false;
    notifyListeners();
  }

  /// Typed into the hidden text field instead of the keypad.
  void typed(String value) {
    if (stage != LockStage.enter) return;
    entry = value.replaceAll(RegExp(r'\D'), '');
    if (entry.length > pinLength) entry = entry.substring(0, pinLength);
    wrong = false;
    notifyListeners();
    if (entry.length == pinLength) _check();
  }

  Future<void> _check() async {
    final prefs = await SharedPreferences.getInstance();
    final ok = prefs.getString(_hashKey) == hashPin(entry, prefs.getString(_saltKey) ?? '', uid);
    if (ok) {
      await _setTries(0);
      stage = LockStage.unlocked;
      entry = '';
      touch();
    } else {
      await _setTries(tries + 1);
      wrong = true;
      shakeTick++;
      if (tries >= maxTries) {
        lockedUntil = DateTime.now().add(cooldown);
        await prefs.setInt(_untilKey, lockedUntil!.millisecondsSinceEpoch);
        _startCooldown();
      }
      Future<void>.delayed(const Duration(milliseconds: 450), () {
        entry = '';
        notifyListeners();
      });
    }
    notifyListeners();
  }

  void _startCooldown() {
    stage = LockStage.cooldown;
    _cooldownTimer?.cancel();
    _cooldownTimer = Timer.periodic(const Duration(seconds: 1), (_) async {
      if (lockedUntil == null || !lockedUntil!.isAfter(DateTime.now())) {
        _cooldownTimer?.cancel();
        lockedUntil = null;
        final prefs = await SharedPreferences.getInstance();
        await prefs.remove(_untilKey);
        await _setTries(0);
        stage = LockStage.enter;
      }
      notifyListeners();
    });
  }

  Duration get cooldownLeft =>
      lockedUntil == null ? Duration.zero : lockedUntil!.difference(DateTime.now());

  Future<void> _setTries(int v) async {
    tries = v;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_triesKey, v);
  }

  // ---------- creating / changing the PIN ----------

  /// "That PIN is too easy to guess": repeats like 111111 or runs like 123456.
  static bool isWeak(String pin) =>
      RegExp(r'^(\d)\1{5}$').hasMatch(pin) || '0123456789'.contains(pin) || '9876543210'.contains(pin);

  /// Saves a new PIN (after the owner was confirmed) and clears any lockout.
  Future<void> savePin(String pin) async {
    final prefs = await SharedPreferences.getInstance();
    final rnd = Random.secure();
    final salt = base64Encode(List<int>.generate(16, (_) => rnd.nextInt(256)));
    await prefs.setString(_saltKey, salt);
    await prefs.setString(_hashKey, hashPin(pin, salt, uid));
    await prefs.remove(_untilKey);
    await _setTries(0);
    _cooldownTimer?.cancel();
    lockedUntil = null;
    stage = LockStage.enter;
    entry = '';
    notifyListeners();
  }

  static String hashPin(String pin, String salt, String uid) {
    // Many rounds so a copied hash can't be brute-forced instantly.
    List<int> bytes = utf8.encode('$salt:$uid:$pin');
    for (var i = 0; i < 10000; i++) {
      bytes = sha256.convert(bytes).bytes;
    }
    return base64Encode(bytes);
  }

  // ---------- locking ----------

  void lock() {
    if (stage != LockStage.unlocked) return;
    stage = LockStage.enter;
    entry = '';
    _idle?.cancel();
    notifyListeners();
  }

  /// Called on any tap in the app; restarts the idle timer.
  void touch() {
    if (stage != LockStage.unlocked) return;
    _idle?.cancel();
    _idle = Timer(idleLimit, lock);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused || state == AppLifecycleState.hidden) {
      _pausedAt ??= DateTime.now();
    } else if (state == AppLifecycleState.resumed) {
      final away = _pausedAt == null ? Duration.zero : DateTime.now().difference(_pausedAt!);
      _pausedAt = null;
      if (away >= idleLimit) lock();
    }
  }

  @override
  void dispose() {
    _idle?.cancel();
    _cooldownTimer?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }
}
