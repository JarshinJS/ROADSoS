import 'dart:async';
import 'package:geolocator/geolocator.dart';
import 'package:another_telephony/telephony.dart' as tel;
import 'package:drift/drift.dart' as drift;
import '../data/database/app_database.dart';

/// Service that handles compiling and sending low-battery safety pings.
///
/// Fetches the device's location, reads emergency contacts, sends SMS alerts
/// via telephony, and logs the outcome in the drift database.
///
/// Example:
/// ```dart
/// final service = BatteryPingService(db);
/// await service.fire(batteryLevel: 5);
/// ```
class BatteryPingService {
  final AppDatabase _db;
  final tel.Telephony _telephony = tel.Telephony.instance;

  /// Creates a [BatteryPingService].
  ///
  /// Parameters:
  /// - [_db]: The Drift [AppDatabase] instance for inserting logs.
  BatteryPingService(this._db);

  /// Performs the location fetch, sends SMS to all contacts, and records an incident log.
  ///
  /// Parameters:
  /// - [batteryLevel]: The battery level percent. Specify `-1` to fire a test ping (bypasses threshold check).
  Future<void> fire({required int batteryLevel}) async {
    try {
      // 1. Get location
      Position? position;
      try {
        position = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.medium,
          timeLimit: const Duration(seconds: 10),
        );
      } catch (e) {
        position = await Geolocator.getLastKnownPosition();
      }

      if (position == null) return;

      // 2. Get contacts
      final contacts = await _db.contactsDao.allContacts();
      if (contacts.isEmpty) return;

      // 3. Send SMS
      final message = 'ROADSoS Battery Safety Ping: Battery at ${batteryLevel == -1 ? "Test" : "$batteryLevel%"}. Last location: https://www.google.com/maps/search/?api=1&query=${position.latitude},${position.longitude}';
      
      for (final contact in contacts) {
        try {
          await _telephony.sendSms(
            to: contact.phone,
            message: message,
          );
        } catch (e) {
          // Log SMS failure for specific contact
        }
      }

      // 4. Record incident
      await _db.incidentsDao.insertIncident(IncidentsTableCompanion.insert(
        type: 'battery_ping',
        outcome: 'ping_sent',
        timestamp: DateTime.now(),
        locationJson: drift.Value('{"lat": ${position.latitude}, "lng": ${position.longitude}, "accuracy": ${position.accuracy}}'),
        contactsNotified: drift.Value(contacts.map((c) => c.name).toList().toString()),
      ));

    } catch (e) {
      // Global fail safe
    }
  }
}
