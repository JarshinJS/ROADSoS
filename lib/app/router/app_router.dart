import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../providers/settings_providers.dart';
import '../../features/onboarding/onboarding_screen.dart';
import '../../features/home/home_screen.dart';
import '../../features/map/map_screen.dart';
import '../../features/emergency_guide/cpr_guide_screen.dart';
import '../../features/settings/settings_screen.dart';
import '../../features/settings/medical_profile_screen.dart';
import '../../features/settings/emergency_contacts_screen.dart';
import '../../features/settings/crash_detection_screen.dart';
import '../../features/settings/battery_settings_screen.dart';
import '../../features/settings/language_screen.dart';
import '../../features/incidents/incident_history_screen.dart';
import '../widgets/scaffold_with_nav_bar.dart';

part 'app_router.g.dart';

/// Configures and returns the application-wide [GoRouter] instance.
///
/// This provider uses [onboardingNotifierProvider] to watch onboarding progress
/// and redirect un-onboarded users back to the onboarding flow automatically.
///
/// The [ref] parameter is used to access other Riverpod providers for routing state.
///
/// Example:
/// ```dart
/// final router = ref.watch(appRouterProvider);
/// ```
@riverpod
GoRouter appRouter(AppRouterRef ref) {
  final onboardingComplete = ref.watch(onboardingNotifierProvider);

  return GoRouter(
    initialLocation: '/',
    redirect: (context, state) {
      final isOnboarding = state.uri.path.startsWith('/onboarding');
      if (!onboardingComplete) {
        return isOnboarding ? null : '/onboarding';
      }
      if (isOnboarding) {
        return '/home';
      }
      return null;
    },
    routes: [
      GoRoute(
        path: '/onboarding',
        builder: (c, s) => const OnboardingScreen(),
      ),
      ShellRoute(
        builder: (c, s, child) => ScaffoldWithNavBar(child: child),
        routes: [
          GoRoute(path: '/home', builder: (c, s) => const HomeScreen()),
          GoRoute(
            path: '/map',
            builder: (c, s) {
              final extra = s.extra as Map<String, dynamic>?;
              return MapScreen(initialFilter: extra?['filter'] as String?);
            },
          ),
          GoRoute(path: '/cpr-guide', builder: (c, s) => const CprGuideScreen()),
          GoRoute(path: '/settings', builder: (c, s) => const SettingsScreen()),
        ],
      ),
      GoRoute(
        path: '/settings/medical',
        pageBuilder: (c, s) => _adaptivePage(c, s, const MedicalProfileScreen()),
      ),
      GoRoute(
        path: '/settings/contacts',
        pageBuilder: (c, s) => _adaptivePage(c, s, const ContactsScreen()),
      ),
      GoRoute(
        path: '/settings/crash',
        pageBuilder: (c, s) => _adaptivePage(c, s, const CrashDetectionScreen()),
      ),
      GoRoute(
        path: '/settings/battery',
        pageBuilder: (c, s) => _adaptivePage(c, s, const BatterySettingsScreen()),
      ),
      GoRoute(
        path: '/settings/language',
        pageBuilder: (c, s) => _adaptivePage(c, s, const LanguageScreen()),
      ),
      GoRoute(
        path: '/incidents',
        pageBuilder: (c, s) => _adaptivePage(c, s, const IncidentHistoryScreen()),
      ),
      GoRoute(path: '/', redirect: (c, s) => '/home'),
    ],
  );
}

/// Helper method to create platform-appropriate transition pages.
///
/// Uses [CupertinoPage] on iOS platform and [MaterialPage] on other platforms.
///
/// Parameters:
/// - [context]: Build context to determine platform settings.
/// - [state]: Router state for the target page.
/// - [child]: The target widget page to transition into.
Page<void> _adaptivePage(BuildContext context, GoRouterState state, Widget child) {
  if (Theme.of(context).platform == TargetPlatform.iOS) {
    return CupertinoPage(child: child);
  }
  return MaterialPage(child: child);
}
