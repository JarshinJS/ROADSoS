import 'package:flutter/material.dart';

/// Represents a single instructional step in the CPR guidance flow.
///
/// Contains visual configurations and localization keys for rendering.
///
/// Example:
/// ```dart
/// final step = CprStep(
///   index: 0,
///   icon: Icons.security,
///   color: Colors.blue,
///   titleKey: 'cprStep1Title',
///   bodyKey: 'cprStep1Body',
///   ttsKey: 'cprStep1Tts',
/// );
/// ```
class CprStep {
  /// The 0-indexed position of this step in the overall CPR instructions sequence.
  final int index;

  /// The icon representing the action required in this step.
  final IconData icon;

  /// The primary color accent associated with this step.
  final Color color;

  /// Localization key for the step's title.
  final String titleKey;

  /// Localization key for the step's descriptive body text.
  final String bodyKey;

  /// Localization key for the text-to-speech narration of this step.
  final String ttsKey;

  /// Creates a [CprStep].
  ///
  /// Parameters:
  /// - [index]: Zero-based index of the step.
  /// - [icon]: Visual icon designator.
  /// - [color]: Accent color for presentation.
  /// - [titleKey]: Localization key for the title.
  /// - [bodyKey]: Localization key for description text.
  /// - [ttsKey]: Localization key for screen narration text.
  const CprStep({
    required this.index,
    required this.icon,
    required this.color,
    required this.titleKey,
    required this.bodyKey,
    required this.ttsKey,
  });
}

/// The static ordered list of CPR guidelines steps.
const List<CprStep> kCprSteps = [
  CprStep(
    index: 0,
    icon: Icons.security,
    color: Color(0xFF1E88E5),
    titleKey: 'cprStep1Title',
    bodyKey: 'cprStep1Body',
    ttsKey: 'cprStep1Tts',
  ),
  CprStep(
    index: 1,
    icon: Icons.touch_app,
    color: Color(0xFF1E88E5),
    titleKey: 'cprStep2Title',
    bodyKey: 'cprStep2Body',
    ttsKey: 'cprStep2Tts',
  ),
  CprStep(
    index: 2,
    icon: Icons.phone_in_talk,
    color: Color(0xFF1E88E5),
    titleKey: 'cprStep3Title',
    bodyKey: 'cprStep3Body',
    ttsKey: 'cprStep3Tts',
  ),
  CprStep(
    index: 3,
    icon: Icons.air,
    color: Color(0xFF1E88E5),
    titleKey: 'cprStep4Title',
    bodyKey: 'cprStep4Body',
    ttsKey: 'cprStep4Tts',
  ),
  CprStep(
    index: 4,
    icon: Icons.favorite,
    color: Color(0xFFE53935),
    titleKey: 'cprStep5Title',
    bodyKey: 'cprStep5Body',
    ttsKey: 'cprStep5Tts',
  ),
  CprStep(
    index: 5,
    icon: Icons.air, // Fixed airway getter issue
    color: Color(0xFF1E88E5),
    titleKey: 'cprStep6Title',
    bodyKey: 'cprStep6Body',
    ttsKey: 'cprStep6Tts',
  ),
  CprStep(
    index: 6,
    icon: Icons.replay,
    color: Color(0xFF1E88E5),
    titleKey: 'cprStep7Title',
    bodyKey: 'cprStep7Body',
    ttsKey: 'cprStep7Tts',
  ),
  CprStep(
    index: 7,
    icon: Icons.check_circle,
    color: Color(0xFF2E7D32),
    titleKey: 'cprStep8Title',
    bodyKey: 'cprStep8Body',
    ttsKey: 'cprStep8Tts',
  ),
];
