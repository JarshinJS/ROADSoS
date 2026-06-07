import 'package:flutter/material.dart';

/// A custom [ThemeExtension] that defines semantic color values for success and warning states.
///
/// These colors are used for status indications throughout the app that fall outside the standard
/// Flutter material color palette.
///
/// Example:
/// ```dart
/// final customColors = Theme.of(context).extension<AppColors>();
/// final warningColor = customColors?.warning;
/// ```
class AppColors extends ThemeExtension<AppColors> {
  /// The color used to indicate a successful state or positive confirmation.
  final Color success;

  /// The color used to indicate caution or a warning state.
  final Color warning;

  /// A muted variation of the success color, typically used for backgrounds.
  final Color successMuted;

  /// A muted variation of the warning color, typically used for backgrounds.
  final Color warningMuted;

  /// Creates an instance of [AppColors] with the specified semantic colors.
  ///
  /// Parameters:
  /// - [success]: The color for success states.
  /// - [warning]: The color for warning states.
  /// - [successMuted]: The muted success color.
  /// - [warningMuted]: The muted warning color.
  const AppColors({
    required this.success,
    required this.warning,
    required this.successMuted,
    required this.warningMuted,
  });

  @override
  ThemeExtension<AppColors> copyWith({
    Color? success,
    Color? warning,
    Color? successMuted,
    Color? warningMuted,
  }) {
    return AppColors(
      success: success ?? this.success,
      warning: warning ?? this.warning,
      successMuted: successMuted ?? this.successMuted,
      warningMuted: warningMuted ?? this.warningMuted,
    );
  }

  @override
  ThemeExtension<AppColors> lerp(ThemeExtension<AppColors>? other, double t) {
    if (other is! AppColors) return this;
    return AppColors(
      success: Color.lerp(success, other.success, t)!,
      warning: Color.lerp(warning, other.warning, t)!,
      successMuted: Color.lerp(successMuted, other.successMuted, t)!,
      warningMuted: Color.lerp(warningMuted, other.warningMuted, t)!,
    );
  }

  /// The light theme color palette definition.
  static const light = AppColors(
    success: Color(0xFF2E7D32),
    warning: Color(0xFFF57F17),
    successMuted: Color(0xFFE8F5E9),
    warningMuted: Color(0xFFFFF8E1),
  );

  /// The dark theme color palette definition.
  static const dark = AppColors(
    success: Color(0xFFA5D6A7),
    warning: Color(0xFFFFCC80),
    successMuted: Color(0xFF1B5E20),
    warningMuted: Color(0xFFE65100),
  );
}
