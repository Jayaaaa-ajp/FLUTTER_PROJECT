import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart' show User;
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/app_user.dart';
import '../data/services/auth_service.dart';
import '../data/repositories/ember_repository.dart';

enum AuthStage { loading, onboarding, signedOut, needsPrivacy, ready, error }

/// Decides which part of the app the player sees: onboarding, login,
/// the privacy consent, or the main tabs.
class AuthViewModel extends ChangeNotifier {
  AuthViewModel(this._auth, this._repo) {
    _init();
  }

  final AuthService _auth;
  final EmberRepository _repo;
  StreamSubscription<User?>? _sub;

  AuthStage stage = AuthStage.loading;
  AppUser? user;
  bool busy = false;
  String? error;

  /// Account has the owner claim (server-verified on every admin call).
  bool isOwner = false;

  /// Showing the owner's admin app instead of the player app.
  bool adminMode = false;

  /// Set by "Owner? Admin login" so we open admin right after signing in.
  bool _wantAdmin = false;

  /// Shown once on the login screen, e.g. when a player tries admin login.
  String? notice;

  /// Profile typed on the sign-up form, saved once the account exists.
  ({String name, String phone})? _pendingProfile;

  static const _onboardingKey = 'onboarding_seen';
  static const _keepKey = 'keep_logged_in';
  static const _notifKey = 'notif_prompt_seen';

  /// "Keep me logged in" on the login screen. When off, the next app start
  /// signs out.
  bool keepLoggedIn = true;

  /// Show "Get reminders before you play" once, right after the privacy consent.
  bool askNotifications = false;

  Future<void> _init() async {
    final prefs = await SharedPreferences.getInstance();
    final seen = prefs.getBool(_onboardingKey) ?? false;
    keepLoggedIn = prefs.getBool(_keepKey) ?? true;
    if (!keepLoggedIn && _auth.currentUser != null) await _auth.signOut();
    _sub = _auth.authStateChanges().listen((fbUser) {
      if (fbUser == null) {
        user = null;
        isOwner = false;
        adminMode = false;
        _set(seen ? AuthStage.signedOut : AuthStage.onboarding);
      } else {
        _loadProfile(fbUser);
      }
    });
  }

  Future<void> finishOnboarding() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_onboardingKey, true);
    _set(AuthStage.signedOut);
  }

  Future<void> _loadProfile(User fbUser) async {
    _set(AuthStage.loading);
    try {
      var me = await _repo.getMe();
      final pending = _pendingProfile;
      if (me == null || pending != null) {
        await _repo.upsertMe(
          name: pending?.name ??
              fbUser.displayName ??
              fbUser.email?.split('@').first ??
              'Player',
          email: fbUser.email ?? '',
          phone: pending?.phone ?? me?.phone ?? fbUser.phoneNumber,
        );
        _pendingProfile = null;
        me = await _repo.getMe();
      }
      user = me;
      isOwner = await _auth.isOwner();
      if (_wantAdmin) {
        _wantAdmin = false;
        if (isOwner) {
          adminMode = true;
        } else {
          notice = 'This account is not the Pickleball App owner. Opening the player app.';
        }
      }
      _set(me != null && me.hasAcceptedPrivacy ? AuthStage.ready : AuthStage.needsPrivacy);
    } catch (e) {
      error = '$e';
      _set(AuthStage.error);
    }
  }

  Future<void> retry() async {
    final u = _auth.currentUser;
    if (u != null) await _loadProfile(u);
  }

  // ---------- actions called by views ----------

  Future<bool> signIn(String email, String password) =>
      _run(() => _auth.signIn(email, password));

  Future<bool> signUp({
    required String name,
    required String email,
    required String phone,
    required String password,
  }) {
    _pendingProfile = (name: name.trim(), phone: phone.trim());
    return _run(() => _auth.signUp(name, email, password));
  }

  Future<bool> signInWithGoogle() => _run(_auth.signInWithGoogle);

  Future<bool> sendPasswordReset(String email) =>
      _run(() => _auth.sendPasswordReset(email));

  Future<bool> acceptPrivacy() => _run(() async {
        await _repo.acceptPrivacy();
        user = await _repo.getMe();
        final prefs = await SharedPreferences.getInstance();
        askNotifications = !(prefs.getBool(_notifKey) ?? false);
        stage = AuthStage.ready;
      });

  /// "Allow notifications" / "Not now" on the reminders screen.
  Future<void> answerNotifications(bool allow) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_notifKey, true);
    askNotifications = false;
    final u = user;
    if (u != null && u.gameReminders != allow) {
      await _run(() async {
        await _repo.updateNotificationPrefs(reminderHours: u.reminderHours, gameReminders: allow, courtUpdates: allow);
        user = await _repo.getMe();
      });
    }
    notifyListeners();
  }

  Future<bool> updateNotificationPrefs({int? reminderHours, bool? gameReminders, bool? courtUpdates}) => _run(() async {
        final u = user!;
        await _repo.updateNotificationPrefs(
          reminderHours: reminderHours ?? u.reminderHours,
          gameReminders: gameReminders ?? u.gameReminders,
          courtUpdates: courtUpdates ?? u.courtUpdates,
        );
        user = await _repo.getMe();
      });

  Future<void> setKeepLoggedIn(bool v) async {
    keepLoggedIn = v;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keepKey, v);
  }

  /// Settings → Change password: emails a reset link to the account.
  Future<bool> sendChangePasswordEmail() => _run(() => _auth.sendPasswordReset(user?.email ?? _auth.email ?? ''));

  /// RA 10173 right to access: everything Ember keeps, as a map.
  Future<Map<String, dynamic>?> myData() async {
    try {
      return await _repo.myData();
    } catch (e) {
      error = '$e';
      notifyListeners();
      return null;
    }
  }

  /// Cancels upcoming games, anonymises the profile, deletes the login.
  Future<bool> deleteAccount() => _run(() async {
        await _repo.deleteMyAccount();
        try {
          await _auth.deleteLogin();
        } catch (_) {
          // Firebase may ask for a recent sign-in; the data is already gone,
          // so just sign out.
          await _auth.signOut();
        }
      });

  Future<bool> updateProfile({required String name, String? phone}) =>
      _run(() async {
        await _repo.updateProfile(name: name.trim(), phone: phone?.trim());
        user = await _repo.getMe();
      });

  Future<void> signOut() => _auth.signOut();

  /// "Owner? Admin login" on the login screen.
  void requestAdminLogin() {
    _wantAdmin = true;
    notifyListeners();
  }

  void cancelAdminLogin() {
    _wantAdmin = false;
    notifyListeners();
  }

  bool get wantsAdmin => _wantAdmin;

  void openAdmin() {
    if (!isOwner) return;
    adminMode = true;
    notifyListeners();
  }

  void openPlayerApp() {
    adminMode = false;
    notifyListeners();
  }

  void clearNotice() => notice = null;

  String? get ownerEmail => _auth.email;
  bool get ownerHasPassword => _auth.hasPassword;

  /// "Confirm it's the owner" before creating or resetting the admin PIN.
  Future<bool> confirmOwner({String? password}) =>
      _run(() => password != null ? _auth.confirmPassword(password) : _auth.confirmWithGoogle());

  Future<bool> _run(Future<void> Function() action) async {
    busy = true;
    error = null;
    notifyListeners();
    try {
      await action();
      return true;
    } catch (e) {
      error = '$e';
      _pendingProfile = null;
      return false;
    } finally {
      busy = false;
      notifyListeners();
    }
  }

  void clearError() {
    error = null;
    notifyListeners();
  }

  void _set(AuthStage s) {
    stage = s;
    notifyListeners();
  }

  @override
  void dispose() {
    _sub?.cancel();
    super.dispose();
  }
}
