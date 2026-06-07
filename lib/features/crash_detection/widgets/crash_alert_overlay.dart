import 'package:flutter/material.dart';
import 'package:vibration/vibration.dart';

/// A full-screen overlay widget that alerts the user when a vehicle crash is detected.
///
/// It sounds vibration alerts, displays options to immediately trigger SOS or dismiss,
/// and starts a 30-second countdown after which it defaults to dismissing (or initiating
/// dispatch flows via callbacks).
///
/// Example:
/// ```dart
/// CrashAlertOverlay(
///   event: myCrashEvent,
///   onTriggerSos: () => handleTriggerSos(),
///   onDismiss: () => handleDismissAlert(),
/// );
/// ```
class CrashAlertOverlay extends StatefulWidget {
  /// The crash event metadata/object associated with this alert.
  final dynamic event;

  /// Callback executed when the user taps the SOS trigger button.
  final VoidCallback onTriggerSos;

  /// Callback executed when the user dismisses the alert or the timer runs out.
  final VoidCallback onDismiss;

  /// Creates a [CrashAlertOverlay] widget.
  ///
  /// Parameters:
  /// - [key]: Optional key for the widget.
  /// - [event]: The crash event data.
  /// - [onTriggerSos]: Action to take when the user manually requests immediate SOS.
  /// - [onDismiss]: Action to take when the alert is dismissed.
  const CrashAlertOverlay({
    super.key,
    required this.event,
    required this.onTriggerSos,
    required this.onDismiss,
  });

  @override
  State<CrashAlertOverlay> createState() => _CrashAlertOverlayState();
}

class _CrashAlertOverlayState extends State<CrashAlertOverlay> with SingleTickerProviderStateMixin {
  late AnimationController _progressController;
  final FocusNode _dismissFocusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    _progressController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 30),
    )..reverse(from: 1.0).then((_) {
      if (mounted) widget.onDismiss();
    });

    _startVibration();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _dismissFocusNode.requestFocus();
    });
  }

  void _startVibration() async {
    if (await Vibration.hasVibrator()) {
      Vibration.vibrate(pattern: [500, 200, 500], repeat: 0);
    }
  }

  @override
  void dispose() {
    _progressController.dispose();
    _dismissFocusNode.dispose();
    Vibration.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      color: Colors.black.withValues(alpha: 0.95),
      child: Stack(
        children: [
          Center(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.emergency_share, size: 80, color: Colors.amber),
                  const SizedBox(height: 24),
                  const Text(
                    "Crash Detected!",
                    style: TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    "Are you in an emergency? ROADSoS will trigger SOS automatically if you don't respond.",
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.white70, fontSize: 18),
                  ),
                  const SizedBox(height: 48),
                  ElevatedButton(
                    onPressed: widget.onTriggerSos,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: colors.primary,
                      foregroundColor: Colors.white,
                      minimumSize: const Size(double.infinity, 64),
                    ),
                    child: const Text("TRIGGER SOS NOW", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  ),
                  const SizedBox(height: 16),
                  OutlinedButton(
                    focusNode: _dismissFocusNode,
                    onPressed: widget.onDismiss,
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.white,
                      side: const BorderSide(color: Colors.white24),
                      minimumSize: const Size(double.infinity, 64),
                    ),
                    child: const Text("I'M OKAY / DISMISS", style: TextStyle(fontSize: 18)),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: AnimatedBuilder(
              animation: _progressController,
              builder: (context, child) {
                return LinearProgressIndicator(
                  value: _progressController.value,
                  backgroundColor: Colors.transparent,
                  color: Colors.white,
                  minHeight: 4,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
