import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../data/database/app_database.dart';
import 'database_providers.dart';

part 'contacts_provider.g.dart';

/// A notifier managing the stream of emergency contacts from the Drift database.
///
/// Handles business logic for adding and removing emergency contacts, enforcing the limits (max 5).
///
/// Example:
/// ```dart
/// final contacts = ref.watch(contactsNotifierProvider);
/// await ref.read(contactsNotifierProvider.notifier).addContact('John Doe', '+1234567890');
/// ```
@riverpod
class ContactsNotifier extends _$ContactsNotifier {
  @override
  Stream<List<ContactsTableData>> build() {
    return ref.watch(contactsDaoProvider).watchContacts();
  }

  /// Validates and adds a new emergency contact to the database.
  ///
  /// Throws an [Exception] if the total contact count is already at the maximum limit of 5.
  ///
  /// Parameters:
  /// - [name]: The display name of the contact.
  /// - [phone]: The E.164 formatted telephone number of the contact.
  Future<void> addContact(String name, String phone) async {
    final current = state.value ?? [];
    if (current.length >= 5) {
      throw Exception('Maximum 5 contacts allowed');
    }

    await ref.read(contactsDaoProvider).insertContact(
      ContactsTableCompanion.insert(name: name, phone: phone),
    );
  }

  /// Removes an existing contact from the database.
  ///
  /// Parameters:
  /// - [id]: The database identifier of the contact to delete.
  Future<void> removeContact(int id) async {
    await ref.read(contactsDaoProvider).deleteContact(id);
  }
}

/// A provider that exposes the total count of registered emergency contacts.
///
/// The [ref] parameter is used to read/watch the contacts list state.
@riverpod
int contactsCount(ContactsCountRef ref) {
  final contacts = ref.watch(contactsNotifierProvider).value;
  return contacts?.length ?? 0;
}
