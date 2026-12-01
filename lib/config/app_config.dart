import 'package:flutter/foundation.dart';

/// App-wide switches. Change these with --dart-define, e.g.
///   flutter run --dart-define=USE_EMULATORS=false
///   flutter run --dart-define=EMU_HOST=192.168.1.20   (physical phone on Wi-Fi)
class AppConfig {
  AppConfig._();

  /// true = talk to the local Firebase emulators (Auth + Data Connect).
  static const bool useEmulators =
      bool.fromEnvironment('USE_EMULATORS', defaultValue: true);

  /// Where the emulators are. Override with --dart-define=EMU_HOST=...
  ///
  /// On Android, FlutterFire rewrites "localhost" and "127.0.0.1" to 10.0.2.2
  /// (Android Studio's virtual phone), which a real phone can't reach. So
  /// Android uses 127.0.0.2: still the phone's own loopback, which
  /// `adb reverse` forwards over USB to this laptop's emulators.
  static String get emulatorHost {
    const override = String.fromEnvironment('EMU_HOST');
    if (override.isNotEmpty) return override;
    if (!kIsWeb && defaultTargetPlatform == TargetPlatform.android) return '127.0.0.2';
    return '127.0.0.1';
  }

  static const int authEmulatorPort = 9099;
  static const int dataConnectEmulatorPort = 9399;

  static const String venue = 'Ember Pickleball · Lanang, Davao City';
  static const String frontDesk = '+63 82 [desk number]';
}
