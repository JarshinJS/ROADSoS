import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_background_service/flutter_background_service.dart';

import 'app/router/app_router.dart';
import 'app/theme/app_theme.dart';
import 'app/widgets/app_overlay_manager.dart';
import 'providers/settings_providers.dart';
import 'services/crash_detection_service.dart';

/// The entry point of the ROADSoS application.
///
/// Initializes flutter bindings, sets up Firebase (if configuration is present),
/// configures the background monitoring services, and runs the root widget.
void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Note: Firebase.initializeApp requires google-services.json for Android
  // and GoogleService-Info.plist for iOS. Assuming they are present
  // or that this is a placeholder build.
  try {
    await Firebase.initializeApp();
  } catch (e) {
    // Log failure but allow app to start for demo/dev
  }

  await initializeBackgroundService();

  runApp(
    const ProviderScope(child: RoadsosApp()),
  );
}

/// Initializes and configures the background service for crash detection.
///
/// This registers the background/foreground execution tasks for both
/// Android and iOS platforms.
///
/// Example:
/// ```dart
/// await initializeBackgroundService();
/// ```
Future<void> initializeBackgroundService() async {
  final service = FlutterBackgroundService();
  await service.configure(
    androidConfiguration: AndroidConfiguration(
      onStart: crashDetectionServiceMain,
      isForegroundMode: true,
      autoStart: true,
      notificationChannelId: 'crash_detection',
      initialNotificationTitle: 'ROADSoS Active',
      initialNotificationContent: 'Monitoring for crashes in background',
      foregroundServiceNotificationId: 888,
    ),
    iosConfiguration: IosConfiguration(
      autoStart: true,
      onForeground: crashDetectionServiceMain,
      onBackground: (ServiceInstance service) => false, // iOS placeholder
    ),
  );
}

/// The root widget of the ROADSoS application.
///
/// Manages the application-wide configuration including themes, localization,
/// and routing.
///
/// Example:
/// ```dart
/// runApp(const ProviderScope(child: RoadsosApp()));
/// ```
class RoadsosApp extends ConsumerWidget {
  /// Creates a [RoadsosApp].
  ///
  /// The [key] parameter is used to configure the widget's key.
  const RoadsosApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(appRouterProvider);
    final locale = ref.watch(localeNotifierProvider);

    return MaterialApp.router(
      title: 'ROADSoS',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.system,
      locale: locale,
      routerConfig: router,
      builder: (context, child) => AppOverlayManager(child: child ?? const SizedBox()),
    );
  }
}
