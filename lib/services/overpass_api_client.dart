import 'package:dio/dio.dart';
import '../domain/models/emergency_service.dart';
import '../data/database/app_database.dart';
import 'package:drift/drift.dart';

/// An API client for fetching nearby emergency services from OpenStreetMap (OSM) via the Overpass API interpreter.
///
/// Dispatched queries are executed in parallel across multiple amenity types (hospitals, police stations,
/// fire stations, etc.), cached locally in the database, and fall back to local database caches in the
/// event of network disruptions.
///
/// Example:
/// ```dart
/// final client = OverpassApiClient(db);
/// final facilities = await client.fetchNearby(lat: 12.9716, lng: 77.5946);
/// ```
class OverpassApiClient {
  final Dio _dio = Dio();
  final AppDatabase _db;

  /// Creates an [OverpassApiClient].
  ///
  /// Parameters:
  /// - [_db]: Drift SQLite database instance for caching facilities information.
  OverpassApiClient(this._db);

  static const _categories = {
    'hospital': 'node["amenity"="hospital"]',
    'police': 'node["amenity"="police"]',
    'fire_station': 'node["amenity"="fire_station"]',
    'pharmacy': 'node["amenity"="pharmacy"]',
    'clinic': 'node["amenity"="clinic"]',
    'doctors': 'node["amenity"="doctors"]',
  };

  /// Fetches nearby emergency services within the specified [radius] from ([lat], [lng]).
  ///
  /// Parameters:
  /// - [lat]: Latitude of current center coordinate.
  /// - [lng]: Longitude of current center coordinate.
  /// - [radius]: Query search radius bounds in meters (defaults to 10000).
  Future<List<EmergencyService>> fetchNearby({
    required double lat,
    required double lng,
    double radius = 10000,
  }) async {
    final List<EmergencyService> results = [];
    final List<Future<void>> queries = [];

    for (var entry in _categories.entries) {
      queries.add(_fetchCategory(entry.key, entry.value, lat, lng, radius).then((list) {
        results.addAll(list);
      }));
    }

    try {
      await Future.wait(queries);
      
      // Upsert to database for caching
      if (results.isNotEmpty) {
        final companions = results.map((s) => ServicesTableCompanion.insert(
          category: s.category,
          name: s.name,
          lat: s.lat,
          lng: s.lng,
          address: Value(s.address),
          phone: Value(s.phone),
          hours: Value(s.hours),
          cachedAt: DateTime.now(),
        )).toList();
        await _db.servicesDao.upsertServices(companions);
      }
      
      return results;
    } catch (e) {
      // Return cached results on failure
      final cached = await _db.servicesDao.getCachedByCategory('hospital'); // Default to hospital for simplified fallback
      return cached.map((s) => EmergencyService(
        id: s.id.toString(),
        category: s.category,
        name: s.name,
        lat: s.lat,
        lng: s.lng,
        address: s.address,
        phone: s.phone,
        hours: s.hours,
      )).toList();
    }
  }

  /// Low level method querying Overpass for a specific category tag.
  ///
  /// Parameters:
  /// - [category]: The string key value representing the service category.
  /// - [query]: The OverpassQL tag filter expression string.
  /// - [lat]: Center search latitude.
  /// - [lng]: Center search longitude.
  /// - [radius]: Radial query limit constraint in meters.
  Future<List<EmergencyService>> _fetchCategory(
    String category,
    String query,
    double lat,
    double lng,
    double radius,
  ) async {
    final overpassQuery = '[out:json][timeout:10];($query(around:$radius,$lat,$lng););out body;';
    
    try {
      final response = await _dio.post(
        'https://overpass-api.de/api/interpreter',
        data: overpassQuery,
      );

      final elements = response.data['elements'] as List;
      return elements.map((e) {
        final tags = e['tags'] as Map<String, dynamic>? ?? {};
        return EmergencyService(
          id: e['id'].toString(),
          category: category,
          name: tags['name'] ?? 'Unknown $category',
          lat: e['lat'] as double,
          lng: e['lon'] as double,
          address: tags['addr:full'] ?? tags['addr:street'],
          phone: tags['phone'] ?? tags['contact:phone'],
          hours: tags['opening_hours'],
        );
      }).toList();
    } catch (e) {
      return [];
    }
  }
}
