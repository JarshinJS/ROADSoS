import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/sos_provider.dart';
import '../../domain/models/sos_state.dart';
import '../../features/sos/widgets/sos_countdown_overlay.dart';
import '../../features/crash_detection/widgets/crash_alert_overlay.dart';
// Note: In a real app, CrashDetectionNotifier would be implemented
// and provided here. For now, we'll use a placeholder or check
// if the service exists.

/// A global overlay manager widget that wraps the application's root router.
///
/// It listens to systemic states like the SOS countdown status and overlays critical UI (e.g.
/// [SosCountdownOverlay] or [CrashAlertOverlay]) on top of the main screen stack.
///
/// Example:
/// ```dart
/// MaterialApp(
///   builder: (context, child) => AppOverlayManager(child: child ?? const SizedBox()),
/// );
/// ```
class AppOverlayManager extends ConsumerWidget {
  /// The main widget subtree to display under the overlays.
  final Widget child;

  /// Creates an [AppOverlayManager].
  ///
  /// Parameters:
  /// - [child]: The main application view tree to display below overlays.
  /// - [key]: Optional key for the widget.
  const AppOverlayManager({required this.child, super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final sosState = ref.watch(sosOrchestratorNotifierProvider);
    // Placeholder for crashEvent until CrashDetectionNotifier is implemented
    const crashEvent = null;

    return Stack(
      children: [
        child,
        if (sosState.status == SosStatus.countdown)
          SosCountdownOverlay(
            mlConfidence: sosState.mlConfidence,
            onCancel: () => ref.read(sosOrchestratorNotifierProvider.notifier).cancel(),
            onConfirm: () => ref.read(sosOrchestratorNotifierProvider.notifier).confirm(),
          ),
        if (crashEvent != null)
          CrashAlertOverlay(
            event: crashEvent,
            onTriggerSos: () {
              // Logic to trigger SOS from crash
            },
            onDismiss: () {
              // Logic to dismiss crash alert
            },
          ),
      ],
    );
  }
}
