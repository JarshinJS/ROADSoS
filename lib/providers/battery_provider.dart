import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:battery_plus/battery_plus.dart';

part 'battery_provider.g.dart';

/// A stream provider that emits the physical device battery level percentage (0 to 100).
///
/// Refreshes the reading immediately upon subscription and polls updates every 30 seconds.
///
/// The [ref] parameter is used to access the provider execution lifecycle context.
///
/// Example:
/// ```dart
/// final level = ref.watch(batteryLevelProvider);
/// ```
@riverpod
Stream<int> batteryLevel(BatteryLevelRef ref) async* {
  final battery = Battery();
  yield await battery.batteryLevel;
  await for (final _ in Stream.periodic(const Duration(seconds: 30))) {
    yield await battery.batteryLevel;
  }
}
