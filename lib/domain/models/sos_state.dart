import 'package:freezed_annotation/freezed_annotation.dart';

part 'sos_state.freezed.dart';

/// Represents the operational phases of an emergency SOS trigger.
enum SosStatus {
  /// App is in monitoring mode, no SOS triggered.
  idle,

  /// Critical crash detected, counting down to dispatch alerts unless manually cancelled.
  countdown,

  /// Alert has been dispatched, actively broadcasting live location.
  active,

  /// The SOS alert countdown was manually aborted by the user.
  cancelled
}

/// Data model representing the state of the active SOS incident flow.
///
/// Example:
/// ```dart
/// final state = SosState(
///   status: SosStatus.countdown,
///   countdownSeconds: 10,
///   mlConfidence: 0.95,
/// );
/// ```
@freezed
class SosState with _$SosState {
  /// Creates an [SosState] instance.
  ///
  /// Parameters:
  /// - [status]: The current active emergency phase.
  /// - [countdownSeconds]: The remaining seconds left in the countdown overlay before auto-dispatch.
  /// - [mlConfidence]: Calculated classifier probability score if triggered automatically.
  /// - [locationLatLng]: User location data at the start or during the SOS state.
  /// - [triggeredAt]: Timestamp indicating when the countdown was initiated.
  /// - [sessionId]: A unique session identifier for tracking this incident.
  const factory SosState({
    required SosStatus status,
    @Default(15) int countdownSeconds,
    double? mlConfidence,
    Object? locationLatLng,
    DateTime? triggeredAt,
    String? sessionId,
  }) = _SosState;
}
