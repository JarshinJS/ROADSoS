import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../domain/models/medical_profile.dart';
import '../data/secure_storage/medical_profile_storage.dart';

part 'medical_profile_provider.g.dart';

/// A provider that exposes the [MedicalProfileStorage] singleton instance.
@Riverpod(keepAlive: true)
MedicalProfileStorage medicalProfileStorage(MedicalProfileStorageRef ref) => MedicalProfileStorage();

/// A notifier that manages asynchronous state changes for the user's [MedicalProfile].
///
/// Coordinates reading from and writing to secure storage.
///
/// Example:
/// ```dart
/// final profileState = ref.watch(medicalProfileNotifierProvider);
/// await ref.read(medicalProfileNotifierProvider.notifier).updateProfile(newProfile);
/// ```
@riverpod
class MedicalProfileNotifier extends _$MedicalProfileNotifier {
  @override
  Future<MedicalProfile?> build() async {
    return ref.watch(medicalProfileStorageProvider).read();
  }

  /// Updates the stored [MedicalProfile] and transitions the notifier state.
  ///
  /// Parameters:
  /// - [profile]: The updated medical profile to encrypt and save.
  Future<void> updateProfile(MedicalProfile profile) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      await ref.read(medicalProfileStorageProvider).write(profile);
      return profile;
    });
  }

  /// Deletes the stored medical profile and resets the state to null.
  Future<void> clearProfile() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      await ref.read(medicalProfileStorageProvider).delete();
      return null;
    });
  }
}

/// A provider that calculates the completeness ratio of the medical profile.
///
/// Computes a score between `0.0` (empty) and `1.0` (all 4 main fields filled).
///
/// The [ref] parameter is used to access notifier state.
@riverpod
double medicalProfileCompleteness(MedicalProfileCompletenessRef ref) {
  final p = ref.watch(medicalProfileNotifierProvider).valueOrNull;
  if (p == null) return 0.0;
  var score = 0.0;
  if (p.bloodType?.isNotEmpty == true) score += 0.25;
  if (p.allergies?.isNotEmpty == true) score += 0.25;
  if (p.medications?.isNotEmpty == true) score += 0.25;
  if (p.emergencyNotes?.isNotEmpty == true) score += 0.25;
  return score;
}
