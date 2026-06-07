// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'contacts_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$contactsCountHash() => r'4005eebd90fb3bbe4bd2cbe895bedc634a9148ae';

/// See also [contactsCount].
@ProviderFor(contactsCount)
final contactsCountProvider = AutoDisposeProvider<int>.internal(
  contactsCount,
  name: r'contactsCountProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$contactsCountHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef ContactsCountRef = AutoDisposeProviderRef<int>;
String _$contactsNotifierHash() => r'90f0ae2e98891ff0744ef6a29d7689cbd6abf664';

/// See also [ContactsNotifier].
@ProviderFor(ContactsNotifier)
final contactsNotifierProvider = AutoDisposeStreamNotifierProvider<
    ContactsNotifier, List<ContactsTableData>>.internal(
  ContactsNotifier.new,
  name: r'contactsNotifierProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$contactsNotifierHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$ContactsNotifier = AutoDisposeStreamNotifier<List<ContactsTableData>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
