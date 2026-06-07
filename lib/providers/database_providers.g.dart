// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$appDatabaseHash() => r'105bd8a8ef41e172ff5db2d8e451479a0697fd42';

/// See also [appDatabase].
@ProviderFor(appDatabase)
final appDatabaseProvider = Provider<AppDatabase>.internal(
  appDatabase,
  name: r'appDatabaseProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$appDatabaseHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef AppDatabaseRef = ProviderRef<AppDatabase>;
String _$incidentsDaoHash() => r'2275ecc850a4b5f9fdddb73c9cf9a7f33b91d3f3';

/// See also [incidentsDao].
@ProviderFor(incidentsDao)
final incidentsDaoProvider = AutoDisposeProvider<IncidentsDao>.internal(
  incidentsDao,
  name: r'incidentsDaoProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$incidentsDaoHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef IncidentsDaoRef = AutoDisposeProviderRef<IncidentsDao>;
String _$contactsDaoHash() => r'9375fb7f968a784c2738002e169fc956967cf5df';

/// See also [contactsDao].
@ProviderFor(contactsDao)
final contactsDaoProvider = AutoDisposeProvider<ContactsDao>.internal(
  contactsDao,
  name: r'contactsDaoProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$contactsDaoHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef ContactsDaoRef = AutoDisposeProviderRef<ContactsDao>;
String _$servicesDaoHash() => r'77de5c409568017c1ce41c17c7237ef73f36d849';

/// See also [servicesDao].
@ProviderFor(servicesDao)
final servicesDaoProvider = AutoDisposeProvider<ServicesDao>.internal(
  servicesDao,
  name: r'servicesDaoProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$servicesDaoHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef ServicesDaoRef = AutoDisposeProviderRef<ServicesDao>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
