/// A utility class that defines standard layout spacing constants.
///
/// Used to maintain consistent padding, margin, and gaps throughout the UI.
///
/// Example:
/// ```dart
/// Padding(
///   padding: const EdgeInsets.all(Spacing.md),
///   child: const Text('Hello'),
/// );
/// ```
abstract final class Spacing {
  /// Extra small spacing (4.0 pixels).
  static const double xs  =  4.0;

  /// Small spacing (8.0 pixels).
  static const double sm  =  8.0;

  /// Medium spacing (16.0 pixels).
  static const double md  = 16.0;

  /// Large spacing (24.0 pixels).
  static const double lg  = 24.0;

  /// Extra large spacing (32.0 pixels).
  static const double xl  = 32.0;

  /// Double extra large spacing (48.0 pixels).
  static const double xxl = 48.0;
}
