import 'dart:async';
import 'package:battery_plus/battery_plus.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Represents the state of the battery safety ping automated monitoring system.
enum BatteryPingState {
  /// Monitoring is running, battery level is healthy/above threshold.
  active,

  /// Battery level is below target threshold, preparing/waiting to send alert.
  warning,

  /// Low battery alert ping has been successfully dispatched to contacts.
  sent,

  /// Battery monitoring ping feature has been disabled by the user.
  disabled
}

/// Stream provider that periodically polls and emits the current [BatteryPingState].
///
/// Reads user configurations from secure storage and queries the physical battery
/// level every 30 seconds to determine if a low-battery safety alert should be sent.
///
/// Example:
/// ```dart
/// final pingState = ref.watch(batterySafetyProvider);
/// ```
final batterySafetyProvider = StreamProvider<BatteryPingState>((ref) async* {
  const storage = FlutterSecureStorage();
  final battery = Battery();

  while (true) {
    final enabled = await storage.read(key: 'battery_ping_enabled') != 'false';
    if (!enabled) {
      yield BatteryPingState.disabled;
    } else {
      final fired = await storage.read(key: 'battery_ping_fired') == 'true';
      if (fired) {
        yield BatteryPingState.sent;
      } else {
        final level = await battery.batteryLevel;
        final thresholdStr = await storage.read(key: 'battery_ping_threshold');
        final threshold = int.tryParse(thresholdStr ?? '5') ?? 5;

        if (level <= threshold) {
          yield BatteryPingState.warning;
        } else {
          yield BatteryPingState.active;
        }
      }
    }
    await Future.delayed(const Duration(seconds: 30));
  }
});
