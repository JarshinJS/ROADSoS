import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geolocator/geolocator.dart';

/// A screen displaying a Google Map layer with markers for nearby emergency services.
///
/// Features customizable category chips to filter for services like hospitals, police,
/// or towing vehicles, and requests location permissions to center on user coordinates.
///
/// Example:
/// ```dart
/// MapScreen(initialFilter: 'hospital');
/// ```
class MapScreen extends StatefulWidget {
  /// The initial service category filter to apply (e.g. 'hospital', 'police').
  final String? initialFilter;

  /// Creates a [MapScreen].
  ///
  /// Parameters:
  /// - [key]: Optional key for the widget.
  /// - [initialFilter]: Category text representation to pre-select upon startup.
  const MapScreen({super.key, this.initialFilter});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  GoogleMapController? _mapController;
  Position? _currentPosition;
  final Set<Marker> _markers = {};
  String _selectedCategory = "hospital";

  @override
  void initState() {
    super.initState();
    if (widget.initialFilter != null) {
      _selectedCategory = widget.initialFilter!;
    }
    _determinePosition();
  }

  Future<void> _determinePosition() async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) return;

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) return;
    }
    
    if (permission == LocationPermission.deniedForever) return;

    final pos = await Geolocator.getCurrentPosition();
    setState(() => _currentPosition = pos);
    
    if (_mapController != null && _currentPosition != null) {
      _mapController!.animateCamera(CameraUpdate.newLatLng(
        LatLng(_currentPosition!.latitude, _currentPosition!.longitude)
      ));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        leading: Navigator.canPop(context) 
          ? IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.white),
              onPressed: () => Navigator.pop(context),
            )
          : null,
        title: const Text('Emergency Map', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        backgroundColor: Colors.black.withValues(alpha: 0.7),
        elevation: 0,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(60),
          child: Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  _CategoryChip(
                    label: "Hospitals",
                    category: "hospital",
                    isSelected: _selectedCategory == "hospital",
                    onSelected: (cat) => setState(() => _selectedCategory = cat),
                  ),
                  _CategoryChip(
                    label: "Ambulance",
                    category: "ambulance",
                    isSelected: _selectedCategory == "ambulance",
                    onSelected: (cat) => setState(() => _selectedCategory = cat),
                  ),
                  _CategoryChip(
                    label: "Police",
                    category: "police",
                    isSelected: _selectedCategory == "police",
                    onSelected: (cat) => setState(() => _selectedCategory = cat),
                  ),
                  _CategoryChip(
                    label: "Tow",
                    category: "tow_truck",
                    isSelected: _selectedCategory == "tow_truck",
                    onSelected: (cat) => setState(() => _selectedCategory = cat),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
      body: Stack(
        children: [
          GoogleMap(
            initialCameraPosition: const CameraPosition(
              target: LatLng(0, 0),
              zoom: 2,
            ),
            onMapCreated: (controller) {
              _mapController = controller;
              controller.setMapStyle(_darkMapStyle);
            },
            myLocationEnabled: true,
            myLocationButtonEnabled: false,
            padding: const EdgeInsets.only(bottom: 120),
            markers: _markers,
          ),
          Positioned(
            bottom: 32,
            right: 16,
            child: FloatingActionButton(
              onPressed: _determinePosition,
              backgroundColor: const Color(0xFFFF4B4B),
              child: const Icon(Icons.my_location, color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  static const String _darkMapStyle = '''
[
  { "elementType": "geometry", "stylers": [{ "color": "#212121" }] },
  { "elementType": "labels.icon", "stylers": [{ "visibility": "off" }] },
  { "elementType": "labels.text.fill", "stylers": [{ "color": "#757575" }] },
  { "elementType": "labels.text.stroke", "stylers": [{ "color": "#212121" }] },
  { "featureType": "administrative", "elementType": "geometry", "stylers": [{ "color": "#757575" }] },
  { "featureType": "poi", "elementType": "geometry", "stylers": [{ "color": "#181818" }] },
  { "featureType": "road", "elementType": "geometry.fill", "stylers": [{ "color": "#2c2c2c" }] },
  { "featureType": "water", "elementType": "geometry", "stylers": [{ "color": "#000000" }] }
]
''';
}

/// A customized chip widget used to select a map filter category.
class _CategoryChip extends StatelessWidget {
  /// The user-facing label text of the chip.
  final String label;

  /// The technical category identifier string (e.g. 'hospital', 'police').
  final String category;

  /// Whether this specific chip is currently selected/active.
  final bool isSelected;

  /// Callback executed when this chip is selected/tapped.
  final Function(String) onSelected;

  /// Creates a [_CategoryChip].
  ///
  /// Parameters:
  /// - [label]: Display name text.
  /// - [category]: The string key value.
  /// - [isSelected]: Selection state boolean flag.
  /// - [onSelected]: Action callback parameter handler.
  const _CategoryChip({
    required this.label,
    required this.category,
    required this.isSelected,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: FilterChip(
        label: Text(label),
        selected: isSelected,
        onSelected: (_) => onSelected(category),
        backgroundColor: const Color(0xFF1A1A1A),
        selectedColor: const Color(0xFFFF4B4B),
        checkmarkColor: Colors.white,
        labelStyle: TextStyle(
          color: isSelected ? Colors.white : const Color(0xFF9E9E9E),
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
        ),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(color: isSelected ? Colors.transparent : const Color(0xFF333333)),
        ),
        showCheckmark: isSelected,
      ),
    );
  }
}
