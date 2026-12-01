import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

/// Thin wrapper around Firebase Auth so view models never import Firebase
/// directly, and errors come back as plain sentences.
class AuthService {
  AuthService(this._auth);
  final FirebaseAuth _auth;

  Stream<User?> authStateChanges() => _auth.authStateChanges();
  User? get currentUser => _auth.currentUser;

  Future<void> signIn(String email, String password) => _guard(
      () => _auth.signInWithEmailAndPassword(email: email.trim(), password: password));

  Future<void> signUp(String name, String email, String password) => _guard(() async {
        final cred = await _auth.createUserWithEmailAndPassword(
            email: email.trim(), password: password);
        await cred.user?.updateDisplayName(name.trim());
      });

  /// Web client ID from google-services.json (client_type 3). Google returns
  /// an ID token for this client, which Firebase Auth accepts.
  static const _webClientId = '433474746300-9vppm0bjhnb3jnql7jm6tt1cnmq5dob8.apps.googleusercontent.com';
  bool _googleReady = false;

  /// Native Google account picker (no browser), so sign-in can't lose its
  /// state when Android switches between the browser and the app.
  Future<AuthCredential?> _googleCredential() async {
    final g = GoogleSignIn.instance;
    if (!_googleReady) {
      await g.initialize(serverClientId: _webClientId);
      _googleReady = true;
    }
    if (!g.supportsAuthenticate()) return null;
    final account = await g.authenticate();
    final idToken = account.authentication.idToken;
    if (idToken == null) throw AuthFailure('Google didn\'t return a sign-in token. Please try again.');
    return GoogleAuthProvider.credential(idToken: idToken);
  }

  Future<void> signInWithGoogle() => _guard(() async {
        final cred = await _googleCredential();
        if (cred == null) {
          await _auth.signInWithProvider(GoogleAuthProvider()); // platforms without a native picker
        } else {
          await _auth.signInWithCredential(cred);
        }
      });

  Future<void> sendPasswordReset(String email) =>
      _guard(() => _auth.sendPasswordResetEmail(email: email.trim()));

  Future<void> signOut() async {
    await _auth.signOut();
    // Forget the Google account too, so the picker shows next time.
    if (_googleReady) await GoogleSignIn.instance.signOut();
  }

  Future<void> deleteLogin() async => _auth.currentUser?.delete();

  /// Owner's email, for the "Confirm it's the owner" step.
  String? get email => _auth.currentUser?.email;

  /// True when the account signs in with email + password (so we can ask for it).
  bool get hasPassword =>
      _auth.currentUser?.providerData.any((p) => p.providerId == 'password') ?? false;

  /// Confirms it's really the owner before creating or resetting the admin PIN.
  Future<void> confirmPassword(String password) => _guard(() async {
        final u = _auth.currentUser!;
        await u.reauthenticateWithCredential(
          EmailAuthProvider.credential(email: u.email!, password: password),
        );
      });

  /// Google owners confirm by signing in with Google again.
  Future<void> confirmWithGoogle() => _guard(() async {
        final cred = await _googleCredential();
        if (cred == null) {
          await _auth.currentUser!.reauthenticateWithProvider(GoogleAuthProvider());
        } else {
          await _auth.currentUser!.reauthenticateWithCredential(cred);
        }
      });

  /// True when this account has the `role: owner` custom claim. The same
  /// claim is what the server checks on every admin operation.
  Future<bool> isOwner() async {
    final u = _auth.currentUser;
    if (u == null) return false;
    final token = await u.getIdTokenResult(true);
    return token.claims?['role'] == 'owner';
  }

  Future<T> _guard<T>(Future<T> Function() run) async {
    try {
      return await run();
    } on FirebaseAuthException catch (e) {
      throw AuthFailure(_friendly(e));
    } on GoogleSignInException catch (e) {
      throw AuthFailure(e.code == GoogleSignInExceptionCode.canceled
          ? 'Sign-in was cancelled.'
          : 'Google sign-in failed. Check your internet and try again.');
    }
  }

  String _friendly(FirebaseAuthException e) => switch (e.code) {
        'invalid-email' => 'That email address doesn\'t look right.',
        'user-not-found' ||
        'wrong-password' ||
        'invalid-credential' =>
          'Email or password is incorrect.',
        'email-already-in-use' => 'An account with that email already exists. Try logging in.',
        'weak-password' => 'Pick a stronger password.',
        'too-many-requests' => 'Too many tries. Wait a minute and try again.',
        'network-request-failed' => 'No internet connection.',
        'operation-not-allowed' =>
          'This sign-in method is turned off in Firebase Console.',
        'web-context-canceled' || 'canceled' => 'Sign-in was cancelled.',
        _ => e.message ?? 'Something went wrong. Please try again.',
      };
}

class AuthFailure implements Exception {
  AuthFailure(this.message);
  final String message;
  @override
  String toString() => message;
}
