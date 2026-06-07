import 'package:freezed_annotation/freezed_annotation.dart';

part 'medical_profile.freezed.dart';
part 'medical_profile.g.dart';

/// Data model representing the user's medical profile.
///
/// Contains health details meant to be shared with first responders in an emergency.
///
/// Example:
/// ```dart
/// final profile = MedicalProfile(
///   bloodType: 'O+',
///   allergies: 'Peanuts',
///   medications: 'None',
///   emergencyNotes: 'Diabetic',
/// );
/// ```
@freezed
class MedicalProfile with _$MedicalProfile {
  /// Creates a [MedicalProfile] instance.
  ///
  /// Parameters:
  /// - [bloodType]: The user's blood group classification (e.g. 'O+', 'AB-').
  /// - [allergies]: Details of any known drug, food, or environmental allergies.
  /// - [medications]: List of active medications the user is taking.
  /// - [emergencyNotes]: Crucial medical advice, conditions, or instructions.
  const factory MedicalProfile({
    String? bloodType,
    String? allergies,
    String? medications,
    String? emergencyNotes,
  }) = _MedicalProfile;

  /// De-serializes a [MedicalProfile] from a JSON map.
  ///
  /// Parameters:
  /// - [json]: The raw key-value mapping containing the profile data.
  factory MedicalProfile.fromJson(Map<String, dynamic> json)
    => _$MedicalProfileFromJson(json);
}
