import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/contacts_provider.dart';

/// A screen that displays and manages the user's emergency contacts list.
///
/// Uses Riverpod providers to query, add, or delete contact records in the database.
/// Restricts contacts to a maximum count of 5.
///
/// Example:
/// ```dart
/// Navigator.push(
///   context,
///   MaterialPageRoute(builder: (context) => const ContactsScreen()),
/// );
/// ```
class ContactsScreen extends ConsumerWidget {
  /// Creates a [ContactsScreen].
  ///
  /// The [key] parameter is used to configure the widget's key.
  const ContactsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final contactsAsync = ref.watch(contactsNotifierProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Emergency Contacts')),
      body: contactsAsync.when(
        data: (contacts) {
          if (contacts.isEmpty) {
            return const _EmptyContactsState();
          }
          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: contacts.length,
            itemBuilder: (context, index) {
              final contact = contacts[index];
              return Card(
                child: ListTile(
                  title: Text(contact.name),
                  subtitle: Text(contact.phone),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () => _showDeleteDialog(context, ref, contact.id, contact.name),
                  ),
                ),
              );
            },
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, s) => Center(child: Text('Error: $e')),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          if (ref.read(contactsCountProvider) >= 5) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Maximum 5 contacts allowed'), backgroundColor: Colors.red),
            );
            return;
          }
          _showAddContactDialog(context, ref);
        },
        label: const Text('ADD CONTACT'),
        icon: const Icon(Icons.add),
      ),
    );
  }

  /// Displays an AlertDialog to collect contact details (name, phone) and inserts it.
  ///
  /// Parameters:
  /// - [context]: Build context to show dialog.
  /// - [ref]: WidgetRef to call contact insertion actions.
  void _showAddContactDialog(BuildContext context, WidgetRef ref) {
    final nameController = TextEditingController();
    final phoneController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add Contact'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(labelText: 'Name'),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: phoneController,
              decoration: const InputDecoration(labelText: 'Phone (+E.164)'),
              keyboardType: TextInputType.phone,
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('CANCEL')),
          ElevatedButton(
            onPressed: () async {
              if (nameController.text.isNotEmpty && phoneController.text.isNotEmpty) {
                try {
                  await ref.read(contactsNotifierProvider.notifier).addContact(
                        nameController.text,
                        phoneController.text,
                      );
                  if (context.mounted) Navigator.pop(context);
                } catch (e) {
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(e.toString()), backgroundColor: Colors.red),
                    );
                  }
                }
              }
            },
            child: const Text('ADD'),
          ),
        ],
      ),
    );
  }

  /// Displays an AlertDialog asking the user to confirm contact deletion.
  ///
  /// Parameters:
  /// - [context]: Build context to show dialog.
  /// - [ref]: WidgetRef to perform delete actions.
  /// - [id]: Database contact identifier to remove.
  /// - [name]: The contact's name for display in confirmation.
  void _showDeleteDialog(BuildContext context, WidgetRef ref, int id, String name) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Contact'),
        content: Text('Are you sure you want to remove $name?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('CANCEL')),
          TextButton(
            onPressed: () async {
              await ref.read(contactsNotifierProvider.notifier).removeContact(id);
              if (context.mounted) Navigator.pop(context);
            },
            child: const Text('DELETE', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}

/// A placeholder layout indicating that no emergency contacts are configured yet.
class _EmptyContactsState extends StatelessWidget {
  /// Creates an [_EmptyContactsState].
  const _EmptyContactsState();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(
            radius: 36,
            backgroundColor: Colors.grey.withValues(alpha: 0.1),
            child: const Icon(Icons.people_outline, size: 36, color: Colors.grey),
          ),
          const SizedBox(height: 16),
          const Text("No contacts yet", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          const Text("Add up to 5 trusted contacts to be notified during emergencies.", 
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.grey),
          ),
        ],
      ),
    );
  }
}
