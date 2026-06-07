import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;
import 'dart:io';

part 'app_database.g.dart';

// ── Tables ──────────────────────────────────────────────

/// Drift table definition for storing incident logs (crashes, manual SOS, battery pings).
class IncidentsTable extends Table {
  /// Unique autoincremented identifier for the incident.
  IntColumn    get id                => integer().autoIncrement()();

  /// The type of incident (e.g. 'crash_auto', 'crash_manual', 'battery_ping').
  TextColumn   get type             => text()();

  /// The machine learning model confidence score (null if not automated detection).
  RealColumn   get mlConfidence     => real().nullable()();

  /// A JSON string containing latitude, longitude, and accuracy details.
  TextColumn   get locationJson     => text().nullable()();

  /// The resolved outcome of the incident (e.g. 'sos_sent', 'cancelled', 'ping_sent').
  TextColumn   get outcome          => text()();

  /// The timestamp indicating when the incident occurred.
  DateTimeColumn get timestamp      => dateTime()();

  /// Local path to any audio recording captured during the incident.
  TextColumn   get audioPath        => text().nullable()();

  /// A JSON string array listing the names of emergency contacts that were notified.
  TextColumn   get contactsNotified => text().nullable()();
}

/// Drift table definition for storing emergency contact details.
class ContactsTable extends Table {
  /// Unique autoincremented identifier for the contact.
  IntColumn  get id    => integer().autoIncrement()();

  /// Name of the contact person.
  TextColumn get name  => text()();

  /// Phone number of the contact in validated format.
  TextColumn get phone => text()();
}

/// Drift table definition for caching emergency service locations from APIs (e.g. Overpass).
class ServicesTable extends Table {
  /// Unique autoincremented identifier for the service.
  IntColumn  get id       => integer().autoIncrement()();

  /// Category classification of the service (e.g., 'hospital', 'fire_station').
  TextColumn get category => text()();

  /// Name of the facility or service point.
  TextColumn get name     => text()();

  /// Latitude coordinate of the service facility.
  RealColumn get lat      => real()();

  /// Longitude coordinate of the service facility.
  RealColumn get lng      => real()();

  /// Street address or textual location description.
  TextColumn get address  => text().nullable()();

  /// Phone contact details if available.
  TextColumn get phone    => text().nullable()();

  /// Operating hours of the facility if available.
  TextColumn get hours    => text().nullable()();

  /// Date and time when the service record was cached locally.
  DateTimeColumn get cachedAt => dateTime()();
}

// ── DAOs ────────────────────────────────────────────────

/// Data Access Object for performing database operations on [IncidentsTable].
@DriftAccessor(tables: [IncidentsTable])
class IncidentsDao extends DatabaseAccessor<AppDatabase>
    with _$IncidentsDaoMixin {
  /// Creates an [IncidentsDao].
  ///
  /// Parameters:
  /// - [db]: The main [AppDatabase] instance.
  IncidentsDao(super.db);

  /// Retrieves a list of all recorded incidents sorted from newest to oldest.
  Future<List<IncidentsTableData>> allIncidents() =>
      (select(incidentsTable)
        ..orderBy([(t) => OrderingTerm.desc(t.timestamp)]))
      .get();

  /// Watches all recorded incidents, emitting a new list on changes, sorted from newest to oldest.
  Stream<List<IncidentsTableData>> watchAllIncidents() =>
      (select(incidentsTable)
        ..orderBy([(t) => OrderingTerm.desc(t.timestamp)]))
      .watch();

  /// Fetches the latest recorded incident by timestamp.
  Future<IncidentsTableData?> latestIncident() =>
      (select(incidentsTable)
        ..orderBy([(t) => OrderingTerm.desc(t.timestamp)])
        ..limit(1))
      .getSingleOrNull();

  /// Inserts a new incident record into the database.
  ///
  /// Parameters:
  /// - [entry]: The companion model containing the incident values to insert.
  Future<void> insertIncident(IncidentsTableCompanion entry) =>
      into(incidentsTable).insert(entry);

  /// Deletes all recorded incidents from the table.
  Future<void> clearAll() => delete(incidentsTable).go();

  /// Counts the number of incidents of a specific [type] that occurred today.
  ///
  /// Parameters:
  /// - [type]: The type of incident to search and count.
  Future<int> countTodayByType(String type) async {
    final today = DateTime.now();
    final start = DateTime(today.year, today.month, today.day);
    final count = await (select(incidentsTable)
      ..where((t) => t.type.equals(type) &
                     t.timestamp.isBiggerThanValue(start)))
        .get();
    return count.length;
  }
}

/// Data Access Object for performing database operations on [ContactsTable].
@DriftAccessor(tables: [ContactsTable])
class ContactsDao extends DatabaseAccessor<AppDatabase>
    with _$ContactsDaoMixin {
  /// Creates a [ContactsDao].
  ///
  /// Parameters:
  /// - [db]: The main [AppDatabase] instance.
  ContactsDao(super.db);

  /// Fetches all stored emergency contacts.
  Future<List<ContactsTableData>> allContacts() =>
      select(contactsTable).get();

  /// Watches stored emergency contacts, emitting updates whenever a change occurs.
  Stream<List<ContactsTableData>> watchContacts() =>
      select(contactsTable).watch();

  /// Inserts a new contact record into the database.
  ///
  /// Parameters:
  /// - [entry]: The companion model containing the contact values to insert.
  Future<void> insertContact(ContactsTableCompanion entry) =>
      into(contactsTable).insert(entry);

  /// Deletes a specific contact by its [id].
  ///
  /// Parameters:
  /// - [id]: The database identifier of the contact to delete.
  Future<void> deleteContact(int id) =>
      (delete(contactsTable)
        ..where((t) => t.id.equals(id)))
      .go();
}

/// Data Access Object for performing database operations on [ServicesTable].
@DriftAccessor(tables: [ServicesTable])
class ServicesDao extends DatabaseAccessor<AppDatabase>
    with _$ServicesDaoMixin {
  /// Creates a [ServicesDao].
  ///
  /// Parameters:
  /// - [db]: The main [AppDatabase] instance.
  ServicesDao(super.db);

  /// Retrieves cached emergency services under a specific category [cat], cached within the last 30 minutes.
  ///
  /// Parameters:
  /// - [cat]: The category of service (e.g. 'hospital').
  Future<List<ServicesTableData>> getCachedByCategory(String cat) =>
      (select(servicesTable)
        ..where((t) => t.category.equals(cat) &
                       t.cachedAt.isBiggerThanValue(
                         DateTime.now().subtract(
                           const Duration(minutes: 30)))))
      .get();

  /// Upserts (inserts or updates on primary key collision) a list of emergency service entries.
  ///
  /// Parameters:
  /// - [entries]: The list of companion objects containing the service data.
  Future<void> upsertServices(
    List<ServicesTableCompanion> entries) async {
    await batch((b) => b.insertAllOnConflictUpdate(
      servicesTable, entries));
  }
}

// ── Database ─────────────────────────────────────────────

/// The primary Drift SQLite database implementation for the ROADSoS application.
///
/// Combines the incident history, emergency contacts, and cached nearby services.
///
/// Example:
/// ```dart
/// final db = AppDatabase();
/// final contacts = await db.contactsDao.allContacts();
/// ```
@DriftDatabase(
  tables: [IncidentsTable, ContactsTable, ServicesTable],
  daos: [IncidentsDao, ContactsDao, ServicesDao],
)
class AppDatabase extends _$AppDatabase {
  /// Creates an [AppDatabase] utilizing a platform-appropriate background SQLite connection.
  AppDatabase() : super(_openConnection());

  @override int get schemaVersion => 1;

  /// Helper to locate the local app storage directory and create the sqlite database file.
  static QueryExecutor _openConnection() {
    return LazyDatabase(() async {
      final dir = await getApplicationDocumentsDirectory();
      final file = File(p.join(dir.path, 'roadsos.sqlite'));
      return NativeDatabase.createInBackground(file);
    });
  }
}
