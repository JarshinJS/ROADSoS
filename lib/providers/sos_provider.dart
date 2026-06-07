import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../services/sos_orchestrator.dart';
import '../domain/models/sos_state.dart';

part 'sos_provider.g.dart';

/// A provider that exposes the [SosOrchestrator] singleton instance.
///
/// Disposes the orchestrator when the provider is cleaned up.
@Riverpod(keepAlive: true)
SosOrchestrator sosOrchestratorService(SosOrchestratorServiceRef ref) {
  final orchestrator = SosOrchestrator();
  ref.onDispose(() => orchestrator.dispose());
  return orchestrator;
}

/// A notifier that exposes the active [SosState] by listening to the [SosOrchestrator] stream.
///
/// Acts as the bridge between UI layers and the global background SOS orchestrator.
///
/// Example:
/// ```dart
/// final sosState = ref.watch(sosOrchestratorNotifierProvider);
/// ref.read(sosOrchestratorNotifierProvider.notifier).trigger();
/// ```
@riverpod
class SosOrchestratorNotifier extends _$SosOrchestratorNotifier {
  @override
  SosState build() {
    final orchestrator = ref.watch(sosOrchestratorServiceProvider);
    
    final subscription = orchestrator.stateStream.listen((s) {
      state = s;
    });
    
    ref.onDispose(() => subscription.cancel());
    
    return orchestrator.currentState;
  }

  /// Initiates the emergency SOS alert countdown.
  ///
  /// Parameters:
  /// - [mlConfidence]: Optional confidence value of the ML detector if auto-triggered.
  void trigger({double? mlConfidence}) =>
    ref.read(sosOrchestratorServiceProvider).trigger(mlConfidence: mlConfidence);

  /// Abruptly concludes the countdown and transitions the SOS status directly to active.
  void confirm() =>
    ref.read(sosOrchestratorServiceProvider).confirm();

  /// Aborts the countdown timer and cancels the emergency broadcast sequence.
  void cancel() =>
    ref.read(sosOrchestratorServiceProvider).cancel();
}
