import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../data/database/app_database.dart';

part 'database_providers.g.dart';

/// A singleton provider that manages the lifecycle of the [AppDatabase] instance.
///
/// Keeps the database instance alive across screen switches and closes the connection
/// when the provider container is disposed.
///
/// The [ref] parameter is used to register cleanup callbacks.
///
/// Example:
/// ```dart
/// final db = ref.watch(appDatabaseProvider);
/// ```
@Riverpod(keepAlive: true)
AppDatabase appDatabase(AppDatabaseRef ref) {
  final db = AppDatabase();
  ref.onDispose(() => db.close());
  return db;
}

/// Provider that exposes the [IncidentsDao] for incident-related query operations.
///
/// The [ref] parameter is used to watch [appDatabaseProvider].
@riverpod
IncidentsDao incidentsDao(IncidentsDaoRef ref) => ref.watch(appDatabaseProvider).incidentsDao;

/// Provider that exposes the [ContactsDao] for contact-related query operations.
///
/// The [ref] parameter is used to watch [appDatabaseProvider].
@riverpod
ContactsDao contactsDao(ContactsDaoRef ref) => ref.watch(appDatabaseProvider).contactsDao;

/// Provider that exposes the [ServicesDao] for nearby emergency service cache query operations.
///
/// The [ref] parameter is used to watch [appDatabaseProvider].
@riverpod
ServicesDao servicesDao(ServicesDaoRef ref) => ref.watch(appDatabaseProvider).servicesDao;
