// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'medical_profile_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$medicalProfileStorageHash() =>
    r'19f7964a4f7ea5fce42cb7eb8668f6b75e03c0e9';

/// See also [medicalProfileStorage].
@ProviderFor(medicalProfileStorage)
final medicalProfileStorageProvider = Provider<MedicalProfileStorage>.internal(
  medicalProfileStorage,
  name: r'medicalProfileStorageProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$medicalProfileStorageHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef MedicalProfileStorageRef = ProviderRef<MedicalProfileStorage>;
String _$medicalProfileCompletenessHash() =>
    r'e77a3dcdf80c52121287a72fbc14ec9ee3c861b5';

/// See also [medicalProfileCompleteness].
@ProviderFor(medicalProfileCompleteness)
final medicalProfileCompletenessProvider = AutoDisposeProvider<double>.internal(
  medicalProfileCompleteness,
  name: r'medicalProfileCompletenessProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$medicalProfileCompletenessHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef MedicalProfileCompletenessRef = AutoDisposeProviderRef<double>;
String _$medicalProfileNotifierHash() =>
    r'e5023ec9e78a0e464f5f76a24630625acecb013b';

/// See also [MedicalProfileNotifier].
@ProviderFor(MedicalProfileNotifier)
final medicalProfileNotifierProvider = AutoDisposeAsyncNotifierProvider<
    MedicalProfileNotifier, MedicalProfile?>.internal(
  MedicalProfileNotifier.new,
  name: r'medicalProfileNotifierProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$medicalProfileNotifierHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$MedicalProfileNotifier = AutoDisposeAsyncNotifier<MedicalProfile?>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
