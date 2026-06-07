import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/material.dart';

part 'settings_providers.g.dart';

/// A provider that exposes the shared preferences storage engine.
///
/// Keeps the instance cached for synchronous configurations.
///
/// The [ref] parameter is used to reference execution contexts.
@Riverpod(keepAlive: true)
Future<SharedPreferences> sharedPrefs(SharedPrefsRef ref) => SharedPreferences.getInstance();

/// A notifier managing the application's active [Locale] setting.
///
/// Reads and persists language choices ('en', 'ta', 'hi') to shared preferences.
///
/// Example:
/// ```dart
/// final locale = ref.watch(localeNotifierProvider);
/// await ref.read(localeNotifierProvider.notifier).setLocale(const Locale('ta'));
/// ```
@riverpod
class LocaleNotifier extends _$LocaleNotifier {
  static const _key = 'locale_v1';

  @override
  Locale build() {
    final prefs = ref.watch(sharedPrefsProvider).valueOrNull;
    final code = prefs?.getString(_key);
    return code != null ? Locale(code) : const Locale('en');
  }

  /// Updates and persists the current locale configuration.
  ///
  /// Parameters:
  /// - [locale]: The target [Locale] language profile to apply.
  Future<void> setLocale(Locale locale) async {
    state = locale;
    final prefs = await ref.read(sharedPrefsProvider.future);
    await prefs.setString(_key, locale.languageCode);
  }
}

/// A notifier managing the configuration toggle of Text-to-Speech (TTS) narration.
///
/// Example:
/// ```dart
/// final ttsEnabled = ref.watch(ttsEnabledNotifierProvider);
/// await ref.read(ttsEnabledNotifierProvider.notifier).toggle(false);
/// ```
@riverpod
class TtsEnabledNotifier extends _$TtsEnabledNotifier {
  static const _key = 'tts_enabled_v1';

  @override
  bool build() {
    final prefs = ref.watch(sharedPrefsProvider).valueOrNull;
    return prefs?.getBool(_key) ?? true;
  }

  /// Toggles the configuration setting.
  ///
  /// Parameters:
  /// - [value]: Set `true` to enable TTS, `false` to mute it.
  Future<void> toggle(bool value) async {
    state = value;
    final prefs = await ref.read(sharedPrefsProvider.future);
    await prefs.setBool(_key, value);
  }
}

/// A notifier tracking whether the user has completed the onboarding flow.
///
/// Example:
/// ```dart
/// final onboardingComplete = ref.watch(onboardingNotifierProvider);
/// ```
@riverpod
class OnboardingNotifier extends _$OnboardingNotifier {
  static const _key = 'onboarding_v1_complete';

  @override
  bool build() {
    final prefs = ref.watch(sharedPrefsProvider).valueOrNull;
    return prefs?.getBool(_key) ?? false;
  }

  /// Marks the onboarding flow as completed and persists it.
  Future<void> markComplete() async {
    state = true;
    final prefs = await ref.read(sharedPrefsProvider.future);
    await prefs.setBool(_key, true);
  }
}
