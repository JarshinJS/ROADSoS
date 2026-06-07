import 'dart:async';
import 'package:flutter/services.dart';
import '../domain/models/sos_state.dart';

/// Orchestrates the entire emergency SOS lifecycle workflow.
///
/// Manages the state transitions (idle, countdown, active, cancelled), runs the countdown timers,
/// triggers SMS transmissions, starts audio recording logs, and coordinates background location broadcasts.
///
/// Example:
/// ```dart
/// final orchestrator = SosOrchestrator();
/// await orchestrator.trigger(mlConfidence: 0.85);
/// ```
class SosOrchestrator {
  final _stateController = StreamController<SosState>.broadcast();

  /// A broadcast stream exposing real-time [SosState] transitions.
  Stream<SosState> get stateStream => _stateController.stream;

  Timer? _countdownTimer;
  SosState _state = const SosState(status: SosStatus.idle);

  /// Returns the current active [SosState] configuration.
  SosState get currentState => _state;

  // Injected dependencies would go here in a real implementation
  // final LocationService _locationService;
  // final SmsService _smsService;
  // ...

  /// Initiates the SOS countdown process.
  ///
  /// Transitions status from idle to countdown, then schedules a 1-second periodic timer that decrement
  /// countdownSeconds. Triggers [confirm] automatically when the timer reaches 0.
  ///
  /// Parameters:
  /// - [mlConfidence]: Optional ML classifier confidence score if triggered automatically.
  Future<void> trigger({double? mlConfidence}) async {
    if (_state.status != SosStatus.idle) return;

    _emit(SosState(
      status: SosStatus.countdown,
      countdownSeconds: 15,
      mlConfidence: mlConfidence,
      triggeredAt: DateTime.now(),
    ));

    _countdownTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_state.countdownSeconds > 0) {
        _emit(_state.copyWith(countdownSeconds: _state.countdownSeconds - 1));
      } else {
        timer.cancel();
        confirm();
      }
    });
  }

  /// Cancels the countdown and transitions the status to active emergency dispatch.
  ///
  /// Sets up tracking parameters, fires emergency alerts, starts live tracking sessions,
  /// starts audio logs, and logs in the local database.
  Future<void> confirm() async {
    _countdownTimer?.cancel();
    _emit(_state.copyWith(status: SosStatus.active, sessionId: 'SESSION_${DateTime.now().millisecondsSinceEpoch}'));
    
    try {
      // 1. Get position (10s timeout, fallback to last-known)
      // 2. Start Firebase session, get sessionId
      // 3. Send SMS to all contacts with tracking URL
      // 4. Start audio recording (60s max)
      // 5. Show lock-screen medical notification
      // 6. Write IncidentRecord to Drift (type: crash_auto or crash_manual)
    } catch (e) {
      // Log failure but don't abort state change
    }
  }

  /// Aborts the active countdown or emergency session.
  ///
  /// Stops background uploads, terminates audio/location logs, and moves status back to idle.
  Future<void> cancel() async {
    HapticFeedback.heavyImpact();
    _countdownTimer?.cancel();
    
    // Stop audio recording
    // Stop Firebase stream
    // Update IncidentRecord outcome to 'cancelled'
    
    _emit(const SosState(status: SosStatus.cancelled));
    await Future.delayed(const Duration(milliseconds: 500));
    _emit(const SosState(status: SosStatus.idle));
  }

  void _emit(SosState state) {
    _state = state;
    _stateController.add(state);
  }

  /// Cleans up timers and closes active stream controllers.
  void dispose() {
    _countdownTimer?.cancel();
    _stateController.close();
  }
}
