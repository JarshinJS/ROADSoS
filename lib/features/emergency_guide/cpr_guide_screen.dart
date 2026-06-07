import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:wakelock_plus/wakelock_plus.dart';
import 'cpr_steps.dart';

/// A screen providing step-by-step guidance for cardiopulmonary resuscitation (CPR).
///
/// Keeps the screen awake using [WakelockPlus] and displays interactive instructions
/// with a rhythmic compression metronome widget for chest compressions.
///
/// Example:
/// ```dart
/// Navigator.push(
///   context,
///   MaterialPageRoute(builder: (context) => const CprGuideScreen()),
/// );
/// ```
class CprGuideScreen extends ConsumerStatefulWidget {
  /// Creates a [CprGuideScreen].
  ///
  /// The [key] parameter is used to configure the widget's key.
  const CprGuideScreen({super.key});

  @override
  ConsumerState<CprGuideScreen> createState() => _CprGuideScreenState();
}

class _CprGuideScreenState extends ConsumerState<CprGuideScreen> {
  int _step = 0;
  final PageController _pageController = PageController();

  @override
  void initState() {
    super.initState();
    WakelockPlus.enable();
  }

  @override
  void dispose() {
    WakelockPlus.disable();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("CPR Guide"),
        actions: [
          IconButton(
            icon: const Icon(Icons.volume_up),
            onPressed: () {
              // Toggle TTS
            },
          ),
        ],
      ),
      body: Column(
        children: [
          LinearProgressIndicator(value: (_step + 1) / 8, minHeight: 4),
          Expanded(
            child: PageView.builder(
              controller: _pageController,
              onPageChanged: (i) => setState(() => _step = i),
              itemCount: kCprSteps.length,
              itemBuilder: (c, i) => _CprStepPage(step: kCprSteps[i]),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(24.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                if (_step > 0)
                  TextButton(
                    onPressed: () => _pageController.previousPage(
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeInOut,
                    ),
                    child: const Text("PREVIOUS"),
                  )
                else
                  const SizedBox(width: 80),
                Text("Step ${_step + 1} of 8", style: const TextStyle(fontWeight: FontWeight.bold)),
                if (_step < 7)
                  ElevatedButton(
                    onPressed: () => _pageController.nextPage(
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeInOut,
                    ),
                    child: const Text("NEXT"),
                  )
                else
                  ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text("DONE"),
                  ),
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          HapticFeedback.heavyImpact();
          launchUrl(Uri.parse('tel:112'));
        },
        icon: const Icon(Icons.phone),
        label: const Text("CALL 112"),
        backgroundColor: theme.colorScheme.primary,
        foregroundColor: Colors.white,
      ),
    );
  }
}

/// A widget representing a single step's content in the CPR Guide.
///
/// Parameters:
/// - [step]: The static model containing data for the specific CPR instruction step.
class _CprStepPage extends StatelessWidget {
  /// The CPR step data containing icons, title, and instructional body text.
  final CprStep step;

  /// Creates a [_CprStepPage].
  ///
  /// Parameters:
  /// - [step]: The CPR instruction data.
  const _CprStepPage({required this.step});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(32.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(step.icon, size: 120, color: step.color),
          const SizedBox(height: 48),
          Text(
            "Step ${step.index + 1}",
            style: TextStyle(color: step.color, fontWeight: FontWeight.bold, letterSpacing: 1.2),
          ),
          const SizedBox(height: 12),
          Text(
            step.titleKey, // Real app would use l10n.translate(step.titleKey)
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 24),
          Text(
            step.bodyKey, // Real app would use l10n.translate(step.bodyKey)
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 16, color: Colors.grey),
          ),
          if (step.index == 4) ...[
            const SizedBox(height: 32),
            const _CompressionBpmWidget(),
          ],
        ],
      ),
    );
  }
}

/// A widget providing a pulsing visual metronome at 110 beats per minute.
///
/// Helps bystanders perform chest compressions at the correct rhythm.
class _CompressionBpmWidget extends StatefulWidget {
  /// Creates a [_CompressionBpmWidget].
  const _CompressionBpmWidget();

  @override
  State<_CompressionBpmWidget> createState() => _CompressionBpmWidgetState();
}

class _CompressionBpmWidgetState extends State<_CompressionBpmWidget> with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 545), // 110 BPM
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ScaleTransition(
          scale: Tween<double>(begin: 1.0, end: 1.2).animate(_controller),
          child: const Icon(Icons.favorite, color: Colors.red, size: 48),
        ),
        const SizedBox(height: 8),
        const Text("PUSH TO THIS BEAT", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.red)),
      ],
    );
  }
}
