import 'package:flutter/material.dart';

/// A screen for configuring the sensitivity levels of automated crash detection.
///
/// Allows the user to select from conservative, balanced, and sensitive modes depending
/// on their vehicle class (e.g. motorcycles vs. cars) to prevent false alerts.
///
/// Example:
/// ```dart
/// Navigator.push(
///   context,
///   MaterialPageRoute(builder: (context) => const CrashDetectionScreen()),
/// );
/// ```
class CrashDetectionScreen extends StatefulWidget {
  /// Creates a [CrashDetectionScreen].
  ///
  /// The [key] parameter is used to configure the widget's key.
  const CrashDetectionScreen({super.key});

  @override
  State<CrashDetectionScreen> createState() => _CrashDetectionScreenState();
}

class _CrashDetectionScreenState extends State<CrashDetectionScreen> {
  String _sensitivity = 'balanced';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Crash Detection')),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          const _DetectionStatusHeader(),
          const SizedBox(height: 32),
          const Text(
            "Sensitivity Level",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          const Text(
            "Higher sensitivity detects minor impacts but may cause false alerts.",
            style: TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 24),
          _SensitivityOption(
            value: 'conservative',
            title: 'Conservative',
            subtitle: 'Recommended for bikes. Avoids false triggers from potholes.',
            selected: _sensitivity == 'conservative',
            onTap: () => setState(() => _sensitivity = 'conservative'),
          ),
          _SensitivityOption(
            value: 'balanced',
            title: 'Balanced',
            subtitle: 'Optimized for cars and SUVs.',
            selected: _sensitivity == 'balanced',
            onTap: () => setState(() => _sensitivity = 'balanced'),
          ),
          _SensitivityOption(
            value: 'sensitive',
            title: 'Sensitive',
            subtitle: 'Detects even minor impacts. Use only in high-risk areas.',
            selected: _sensitivity == 'sensitive',
            onTap: () => setState(() => _sensitivity = 'sensitive'),
          ),
          const SizedBox(height: 32),
          const Divider(),
          const ListTile(
            contentPadding: EdgeInsets.zero,
            title: Text("ML Model Version"),
            trailing: Text("v1.0.4 (Latest)", style: TextStyle(fontWeight: FontWeight.bold)),
          ),
          const ListTile(
            contentPadding: EdgeInsets.zero,
            title: Text("Last Calibration"),
            trailing: Text("2024-05-20"),
          ),
        ],
      ),
    );
  }
}

/// A header widget displaying the status of the sensor monitoring service.
class _DetectionStatusHeader extends StatelessWidget {
  /// Creates a [_DetectionStatusHeader].
  const _DetectionStatusHeader();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.green.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.green.withValues(alpha: 0.3)),
      ),
      child: Column(
        children: [
          Row(
            children: [
              const Icon(Icons.check_circle, color: Colors.green, size: 32),
              const SizedBox(width: 16),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Service Running", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                  Text("Monitoring sensors at 50Hz", style: TextStyle(color: Colors.green.shade700)),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// A custom radio choice widget representing a sensitivity level configuration.
class _SensitivityOption extends StatelessWidget {
  /// The technical string value matching this choice.
  final String value;

  /// The visual title text of this choice.
  final String title;

  /// Explanatory details text for the choice.
  final String subtitle;

  /// Indicates if this option is currently selected.
  final bool selected;

  /// Action callback triggered upon tap.
  final VoidCallback onTap;

  /// Creates a [_SensitivityOption].
  ///
  /// Parameters:
  /// - [value]: Sensitivity config key.
  /// - [title]: Main selection text.
  /// - [subtitle]: Explanation text.
  /// - [selected]: Active state boolean flag.
  /// - [onTap]: Handle taps event callback.
  const _SensitivityOption({
    required this.value,
    required this.title,
    required this.subtitle,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return RadioListTile<String>(
      value: value,
      groupValue: selected ? value : '',
      onChanged: (_) => onTap(),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text(subtitle),
      activeColor: colors.primary,
      contentPadding: EdgeInsets.zero,
    );
  }
}
