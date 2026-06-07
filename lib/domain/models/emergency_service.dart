import 'package:freezed_annotation/freezed_annotation.dart';

part 'emergency_service.freezed.dart';

/// Data model representing an emergency service facility (e.g. hospital, fire station).
///
/// Contains geographical coordinates, contact information, and calculated distance.
///
/// Example:
/// ```dart
/// final service = EmergencyService(
///   id: '123',
///   category: 'hospital',
///   name: 'City General Hospital',
///   lat: 12.9716,
///   lng: 77.5946,
///   address: '123 Main St',
///   phone: '+919999999999',
///   hours: '24/7',
///   distanceKm: 2.5,
/// );
/// ```
@freezed
class EmergencyService with _$EmergencyService {
  /// Creates an [EmergencyService] instance.
  ///
  /// Parameters:
  /// - [id]: The unique identifier of the service facility (often from OSM/Overpass).
  /// - [category]: The type of service, e.g. 'hospital', 'fire_station', 'police'.
  /// - [name]: The display name of the facility.
  /// - [lat]: Latitude location coordinate.
  /// - [lng]: Longitude location coordinate.
  /// - [address]: The physical/street address of the service.
  /// - [phone]: The telephone contact number.
  /// - [hours]: The operational hours of the facility (e.g. '24/7').
  /// - [distanceKm]: The calculated distance from the current user in kilometers.
  const factory EmergencyService({
    required String id,
    required String category,
    required String name,
    required double lat,
    required double lng,
    String? address,
    String? phone,
    String? hours,
    double? distanceKm,
  }) = _EmergencyService;
}
