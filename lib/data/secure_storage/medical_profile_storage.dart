import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'dart:convert';
import '../../domain/models/medical_profile.dart';

/// Secure storage manager for the user's [MedicalProfile].
///
/// Encrypts and persists sensitive medical data locally on the device using
/// [FlutterSecureStorage] keychain (iOS) and keystore (Android).
///
/// Example:
/// ```dart
/// final storage = MedicalProfileStorage();
/// await storage.write(myMedicalProfile);
/// final profile = await storage.read();
/// ```
class MedicalProfileStorage {
  static const _storage = FlutterSecureStorage(
    iOptions: IOSOptions(
      accessibility: KeychainAccessibility.first_unlock,
    ),
    aOptions: AndroidOptions(
      // encryptedSharedPreferences is deprecated and removed in v11/latest
    ),
  );

  static const _key = 'medical_profile_v1';

  /// Reads and decrypts the [MedicalProfile] from secure storage.
  ///
  /// Returns `null` if the profile is not found or if parsing fails.
  Future<MedicalProfile?> read() async {
    try {
      final raw = await _storage.read(key: _key);
      if (raw == null) return null;
      return MedicalProfile.fromJson(
        jsonDecode(raw) as Map<String, dynamic>);
    } catch (e) {
      // In case of decryption failure or corrupted data, return null
      return null;
    }
  }

  /// Encrypts and writes the [MedicalProfile] to secure storage.
  ///
  /// Parameters:
  /// - [profile]: The medical profile data structure to be stored securely.
  Future<void> write(MedicalProfile profile) async {
    await _storage.write(
      key: _key,
      value: jsonEncode(profile.toJson()),
    );
  }

  /// Deletes the [MedicalProfile] from secure storage.
  Future<void> delete() => _storage.delete(key: _key);
}
