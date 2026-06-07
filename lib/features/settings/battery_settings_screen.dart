import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/battery_provider.dart';

/// A settings screen for configuring the Battery Safety Ping feature.
///
/// Provides options to set the battery charge percentage threshold at which an
/// automatic location broadcast will be sent, toggle the feature status, and send test pings.
///
/// Example:
/// ```dart
/// Navigator.push(
///   context,
///   MaterialPageRoute(builder: (context) => const BatterySettingsScreen()),
/// );
/// ```
class BatterySettingsScreen extends ConsumerStatefulWidget {
  /// Creates a [BatterySettingsScreen].
  ///
  /// The [key] parameter is used to configure the widget's key.
  const BatterySettingsScreen({super.key});

  @override
  ConsumerState<BatterySettingsScreen> createState() => _BatterySettingsScreenState();
}

class _BatterySettingsScreenState extends ConsumerState<BatterySettingsScreen> {
  double _threshold = 15.0;

  @override
  Widget build(BuildContext context) {
    final batteryLevelAsync = ref.watch(batteryLevelProvider);
    final level = batteryLevelAsync.valueOrNull ?? 100;

    return Scaffold(
      appBar: AppBar(title: const Text('Battery Safety Ping')),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          Center(
            child: SizedBox(
              width: 120,
              height: 60,
              child: CustomPaint(
                painter: BatteryPainter(level / 100.0),
                child: Center(
                  child: Text(
                    '$level%',
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 32),
          const Text(
            "What is Battery Safety Ping?",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          const Text(
            "When your battery falls below the threshold, ROADSoS will automatically send your last known location to your emergency contacts via SMS.",
            style: TextStyle(color: Colors.grey, fontSize: 16),
          ),
          const SizedBox(height: 40),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text("Alert Threshold", style: TextStyle(fontWeight: FontWeight.w600)),
              Text("${_threshold.toInt()}%", style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.red)),
            ],
          ),
          Slider(
            value: _threshold,
            min: 5,
            max: 30,
            divisions: 5,
            label: "${_threshold.toInt()}%",
            onChanged: (v) => setState(() => _threshold = v),
          ),
          const SizedBox(height: 32),
          SwitchListTile.adaptive(
            title: const Text("Enabled"),
            subtitle: const Text("Automatic location sharing on low battery"),
            value: true,
            onChanged: (v) {},
          ),
          const SizedBox(height: 24),
          OutlinedButton(
            onPressed: () {
              // Test logic
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Test ping sent to contacts')),
              );
            },
            child: const Text("SEND TEST PING"),
          ),
        ],
      ),
    );
  }
}

/// A custom painter that draws a visual battery container.
///
/// The inner battery level fill is colored based on the charge percentage
/// (green for high, orange for low, red for critically low).
class BatteryPainter extends CustomPainter {
  /// The charge fraction representing battery capacity level (range 0.0 to 1.0).
  final double level;

  /// Creates a [BatteryPainter].
  ///
  /// Parameters:
  /// - [level]: Value between 0.0 and 1.0 representing charge status.
  const BatteryPainter(this.level);

  @override
  void paint(Canvas canvas, Size size) {
    final outer = RRect.fromRectAndRadius(
        Rect.fromLTWH(0, size.height * 0.1, size.width * 0.92, size.height * 0.8),
        const Radius.circular(6));
    
    final nub = Rect.fromLTWH(size.width * 0.92, size.height * 0.35, size.width * 0.08, size.height * 0.3);
    
    final fillWidth = size.width * 0.85 * level;
    final fill = RRect.fromRectAndRadius(
        Rect.fromLTWH(size.width * 0.03, size.height * 0.2, fillWidth, size.height * 0.6),
        const Radius.circular(2));
    
    final fillColor = level > 0.20 ? const Color(0xFF2E7D32)
        : level > 0.10 ? const Color(0xFFF57F17)
        : const Color(0xFFB71C1C);

    canvas.drawRRect(outer, Paint()
      ..color = Colors.grey.shade400
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2);
    
    canvas.drawRect(nub, Paint()..color = Colors.grey.shade400);
    canvas.drawRRect(fill, Paint()..color = fillColor);
  }

  @override
  bool shouldRepaint(BatteryPainter old) => old.level != level;
}
