import 'package:freezed_annotation/freezed_annotation.dart';

part 'incident_record.freezed.dart';

/// Data model representing a saved incident log record.
///
/// Tracks the type of incident, location, timing, outcomes, and notifications.
///
/// Example:
/// ```dart
/// final record = IncidentRecord(
///   type: 'crash_auto',
///   outcome: 'sos_sent',
///   timestamp: DateTime.now(),
///   mlConfidence: 0.92,
///   lat: 37.7749,
///   lng: -122.4194,
///   contactsNotified: ['Mom', 'Dad'],
/// );
/// ```
@freezed
class IncidentRecord with _$IncidentRecord {
  /// Creates an [IncidentRecord] instance.
  ///
  /// Parameters:
  /// - [type]: The type of incident, e.g. 'crash_auto', 'crash_manual', 'battery_ping'.
  /// - [outcome]: The final resolution status, e.g. 'sos_sent', 'cancelled', 'ping_sent'.
  /// - [timestamp]: The date and time when the incident took place.
  /// - [mlConfidence]: Optional confidence value computed by the machine learning algorithm.
  /// - [lat]: Optional latitude coordinate at the time of the incident.
  /// - [lng]: Optional longitude coordinate at the time of the incident.
  /// - [audioPath]: Optional file system path to captured audio logs.
  /// - [contactsNotified]: Names of contacts that received emergency SMS alerts.
  const factory IncidentRecord({
    required String type,
    required String outcome,
    required DateTime timestamp,
    double? mlConfidence,
    double? lat,
    double? lng,
    String? audioPath,
    @Default([]) List<String> contactsNotified,
  }) = _IncidentRecord;
}
