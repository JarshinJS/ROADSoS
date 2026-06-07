import 'dart:math' as math;
import 'package:flutter_background_service/flutter_background_service.dart';
import 'package:sensors_plus/sensors_plus.dart';
import 'package:tflite_flutter/tflite_flutter.dart';

/// Pre-configured probability thresholds representing different detection sensitivities.
const Map<String, double> sensitivityThreshold = {
  /// Higher threshold (0.92): Requires very high confidence to trigger. Reduces false triggers.
  'conservative': 0.92,

  /// Medium threshold (0.80): Default balanced config for typical driving conditions.
  'balanced':     0.80,

  /// Lower threshold (0.65): Triggers easily. Best for high-risk profiles.
  'sensitive':    0.65,
};

/// The execution entry point for the background crash monitoring service.
///
/// Runs in a separate isolate (background service context), loads the TensorFlow Lite
/// `crash_classifier.tflite` model, buffers rolling accelerometer readings of size 100,
/// runs model classification, and fires IPC events to notify the foreground application on crashes.
///
/// Parameters:
/// - [service]: The instance interface to configure background IPC channels.
///
/// Example:
/// ```dart
/// AndroidConfiguration(onStart: crashDetectionServiceMain)
/// ```
@pragma('vm:entry-point')
void crashDetectionServiceMain(ServiceInstance service) async {
  Interpreter? interpreter;
  try {
    interpreter = await Interpreter.fromAsset('assets/models/crash_classifier.tflite');
  } catch (e) {
    // Fallback logic handled in the window processing
  }

  final List<List<double>> window = [];
  int consecutiveCount = 0;
  DateTime? lastTriggered;
  double currentThreshold = sensitivityThreshold['balanced']!;

  service.on('set_sensitivity').listen((event) {
    final sensitivity = event?['sensitivity'] as String?;
    if (sensitivity != null && sensitivityThreshold.containsKey(sensitivity)) {
      currentThreshold = sensitivityThreshold[sensitivity]!;
    }
  });

  userAccelerometerEventStream().listen((UserAccelerometerEvent event) {
    window.add([event.x, event.y, event.z]);
    if (window.length > 100) {
      window.removeAt(0);
    }

    if (window.length == 100) {
      if (lastTriggered != null &&
          DateTime.now().difference(lastTriggered!) < const Duration(seconds: 120)) {
        return;
      }

      bool crashDetected = false;
      double probability = 0.0;
      String source = 'ml_classifier';

      if (interpreter != null) {
        final input = window.expand((e) => e).toList();
        final output = List<double>.filled(1, 0).reshape([1, 1]);
        interpreter.run(input, output);
        probability = output[0][0];

        if (probability >= currentThreshold) {
          consecutiveCount++;
        } else {
          consecutiveCount = 0;
        }

        if (consecutiveCount >= 3) {
          crashDetected = true;
        }
      } else {
        // Fallback: check peak acceleration
        source = 'raw_threshold';
        double maxAcc = 0.0;
        for (var read in window) {
          double acc = math.sqrt(read[0] * read[0] + read[1] * read[1] + read[2] * read[2]);
          if (acc > maxAcc) maxAcc = acc;
        }
        if (maxAcc > 25.0) {
          crashDetected = true;
          probability = 1.0;
        }
      }

      if (crashDetected) {
        lastTriggered = DateTime.now();
        consecutiveCount = 0;
        service.invoke('crash_detected', {
          'probability': probability,
          'source': source,
        });
      }
    }
  });
}
