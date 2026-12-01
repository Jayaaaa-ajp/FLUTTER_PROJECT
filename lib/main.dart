import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'app.dart';
import 'config/app_config.dart';
import 'view_models/admin_view_model.dart';
import 'view_models/admin_lock_view_model.dart';
import 'view_models/auth_view_model.dart';
import 'view_models/bookings_view_model.dart';
import 'view_models/catalog_view_model.dart';
import 'view_models/help_view_model.dart';
import 'view_models/notifications_view_model.dart';
import 'view_models/shell_view_model.dart';
import 'view_models/theme_view_model.dart';
import 'dataconnect_generated/ember.dart';
import 'firebase_options.dart';
import 'data/repositories/admin_repository.dart';
import 'data/services/auth_service.dart';
import 'data/repositories/ember_repository.dart';

export 'app.dart' show EmberApp;

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  final auth = FirebaseAuth.instance;
  final connector = EmberConnector.instance;
  if (AppConfig.useEmulators) {
    await auth.useAuthEmulator(AppConfig.emulatorHost, AppConfig.authEmulatorPort);
    connector.dataConnect
        .useDataConnectEmulator(AppConfig.emulatorHost, AppConfig.dataConnectEmulatorPort);
  }

  // MVVM: Data (repositories/services talk to Firebase) → ViewModels (screen
  // state and actions) → Views (widgets that only read ViewModels).
  final authService = AuthService(auth);
  final repo = EmberRepository(connector);
  final adminRepo = AdminRepository(connector);

  runApp(
    MultiProvider(
      providers: [
        Provider.value(value: repo),
        ChangeNotifierProvider(create: (_) => AdminViewModel(adminRepo, repo)),
        ChangeNotifierProvider(create: (_) => AdminLockViewModel()),
        ChangeNotifierProvider(create: (_) => ThemeViewModel()),
        ChangeNotifierProvider(create: (_) => AuthViewModel(authService, repo)),
        ChangeNotifierProvider(create: (_) => ShellViewModel()),
        ChangeNotifierProvider(create: (_) => CatalogViewModel(repo)),
        ChangeNotifierProvider(create: (_) => BookingsViewModel(repo)),
        ChangeNotifierProvider(create: (_) => NotificationsViewModel(repo)),
        ChangeNotifierProvider(create: (_) => HelpViewModel(repo)),
      ],
      child: const EmberApp(),
    ),
  );
}
