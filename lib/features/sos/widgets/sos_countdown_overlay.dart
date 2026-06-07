import 'package:flutter/material.dart';

/// A high-impact full-screen overlay widget containing a 15-second circular countdown timer.
///
/// Prevents accidental triggers by allowing the user to tap "I'M OKAY" to cancel,
/// while automatically escalating to emergency dispatch once the countdown reaches zero.
///
/// Example:
/// ```dart
/// SosCountdownOverlay(
///   mlConfidence: 0.96,
///   onCancel: () => cancelSosDispatch(),
///   onConfirm: () => confirmAndSendSos(),
/// );
/// ```
class SosCountdownOverlay extends StatefulWidget {
  /// The confidence score of the ML crash classifier model, if this was auto-triggered.
  final double? mlConfidence;

  /// Callback executed when the user manually cancels the SOS alert.
  final VoidCallback onCancel;

  /// Callback executed when the countdown expires, confirming and sending the SOS.
  final VoidCallback onConfirm;

  /// Creates an [SosCountdownOverlay] widget.
  ///
  /// Parameters:
  /// - [key]: Optional key for the widget.
  /// - [mlConfidence]: Optional ML classifier confidence level.
  /// - [onCancel]: Action handler to abort dispatch.
  /// - [onConfirm]: Action handler when timer completes.
  const SosCountdownOverlay({
    super.key,
    this.mlConfidence,
    required this.onCancel,
    required this.onConfirm,
  });

  @override
  State<SosCountdownOverlay> createState() => _SosCountdownOverlayState();
}

class _SosCountdownOverlayState extends State<SosCountdownOverlay> with SingleTickerProviderStateMixin {
  late AnimationController _iconController;
  final FocusNode _cancelFocusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    _iconController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    )..repeat(reverse: true);
    
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _cancelFocusNode.requestFocus();
    });
  }

  @override
  void dispose() {
    _iconController.dispose();
    _cancelFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      color: Colors.black.withValues(alpha: 0.9),
      child: Stack(
        children: [
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ScaleTransition(
                  scale: Tween<double>(begin: 0.95, end: 1.05).animate(_iconController),
                  child: Icon(Icons.warning_rounded, size: 80, color: colors.error),
                ),
                const SizedBox(height: 32),
                TweenAnimationBuilder<int>(
                  tween: IntTween(begin: 15, end: 0),
                  duration: const Duration(seconds: 15),
                  onEnd: widget.onConfirm,
                  builder: (context, value, child) {
                    return Stack(
                      alignment: Alignment.center,
                      children: [
                        SizedBox(
                          width: 160,
                          height: 160,
                          child: CircularProgressIndicator(
                            value: value / 15.0,
                            strokeWidth: 8,
                            color: colors.primary,
                          ),
                        ),
                        Text(
                          '$value',
                          style: const TextStyle(
                            fontSize: 96,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    );
                  },
                ),
                const SizedBox(height: 48),
                ElevatedButton(
                  focusNode: _cancelFocusNode,
                  onPressed: widget.onCancel,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: colors.primary,
                    minimumSize: const Size(240, 56),
                    shape: const StadiumBorder(),
                  ),
                  child: const Text("I'M OKAY", style: TextStyle(fontSize: 18, letterSpacing: 1.2)),
                ),
                if (widget.mlConfidence != null) ...[
                  const SizedBox(height: 32),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 48),
                    child: Column(
                      children: [
                        const Text(
                          "Crash Confidence",
                          style: TextStyle(color: Colors.white70, fontSize: 14),
                        ),
                        const SizedBox(height: 8),
                        LinearProgressIndicator(
                          value: widget.mlConfidence,
                          backgroundColor: Colors.white10,
                          color: Colors.amber,
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
          const Positioned(
            top: 64,
            left: 0,
            right: 0,
            child: Center(
              child: Text(
                "SOS Activating...",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
