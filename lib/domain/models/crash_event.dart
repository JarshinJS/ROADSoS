import 'package:freezed_annotation/freezed_annotation.dart';

part 'crash_event.freezed.dart';

/// Data model representing a detected vehicle crash event.
///
/// Holds the calculated confidence probability, detection source, and timestamp.
///
/// Example:
/// ```dart
/// final event = CrashEvent(
///   probability: 0.89,
///   detectedAt: DateTime.now(),
///   source: 'ml_classifier',
/// );
/// ```
@freezed
class CrashEvent with _$CrashEvent {
  /// Creates a [CrashEvent] instance.
  ///
  /// Parameters:
  /// - [probability]: The confidence level or probability score of the crash detection.
  /// - [detectedAt]: The date and time when the crash event was identified.
  /// - [source]: The method or source of detection, typically 'ml_classifier' or 'raw_threshold'.
  const factory CrashEvent({
    required double probability,
    required DateTime detectedAt,
    required String source,
  }) = _CrashEvent;
}
