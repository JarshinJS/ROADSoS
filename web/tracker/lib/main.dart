import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
// import 'package:roadsos_tracker/firebase_options.dart'; // User needs to generate this for web

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    // options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const TrackerApp());
}

class TrackerApp extends StatelessWidget {
  const TrackerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ROADSoS Live Tracker',
      theme: ThemeData.dark(),
      home: const TrackerPage(),
    );
  }
}

class TrackerPage extends StatefulWidget {
  const TrackerPage({super.key});

  @override
  State<TrackerPage> createState() => _TrackerPageState();
}

class _TrackerPageState extends State<TrackerPage> {
  String? _sessionId;
  Map<String, dynamic>? _location;
  Map<String, dynamic>? _meta;
  GoogleMapController? _mapController;
  bool _isLoading = true;
  bool _isExpired = false;

  @override
  void initState() {
    super.initState();
    _sessionId = Uri.base.queryParameters['session'];
    if (_sessionId != null) {
      _listenToSession();
    } else {
      setState(() {
        _isLoading = false;
        _isExpired = true;
      });
    }
  }

  void _listenToSession() {
    final sessionRef = FirebaseDatabase.instance.ref('sos_sessions/$_sessionId');
    
    sessionRef.onValue.listen((event) {
      if (!mounted) return;
      final data = event.snapshot.value as Map?;
      if (data == null) {
        setState(() {
          _isLoading = false;
          _isExpired = true;
        });
        return;
      }

      final meta = Map<String, dynamic>.from(data['meta'] ?? {});
      final location = Map<String, dynamic>.from(data['location'] ?? {});
      final expiresAt = meta['expiresAt'] as int?;

      if (expiresAt != null && expiresAt < DateTime.now().millisecondsSinceEpoch) {
        setState(() {
          _isLoading = false;
          _isExpired = true;
        });
        return;
      }

      setState(() {
        _meta = meta;
        _location = location;
        _isLoading = false;
      });

      if (_mapController != null && _location != null) {
        _mapController!.animateCamera(
          CameraUpdate.newLatLng(LatLng(_location!['lat'], _location!['lng'])),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) return const Scaffold(body: Center(child: CircularProgressIndicator()));
    if (_isExpired) {
      return const Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.timer_off, size: 80, color: Colors.grey),
              SizedBox(height: 20),
              Text("This tracking link has expired.", style: TextStyle(fontSize: 20)),
            ],
          ),
        ),
      );
    }

    final latLng = LatLng(_location?['lat'] ?? 0, _location?['lng'] ?? 0);
    final status = _meta?['status'] as String?;
    final updatedAt = _location?['updatedAt'] as int?;
    final timeStr = updatedAt != null 
      ? "Updated ${DateTime.now().difference(DateTime.fromMillisecondsSinceEpoch(updatedAt)).inSeconds}s ago"
      : "";

    return Scaffold(
      body: Stack(
        children: [
          GoogleMap(
            initialCameraPosition: CameraPosition(target: latLng, zoom: 15),
            onMapCreated: (c) => _mapController = c,
            markers: {
              Marker(
                markerId: const MarkerId('victim'),
                position: latLng,
                icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed),
              ),
            },
          ),
          if (status == 'resolved')
            Positioned(
              top: 0, left: 0, right: 0,
              child: Container(
                color: Colors.green,
                padding: const EdgeInsets.all(10),
                child: const Text(
                  "This person has marked themselves safe.",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ),
          Positioned(
            bottom: 20, left: 20, right: 20,
            child: Card(
              color: Colors.black.withValues(alpha: 0.8),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(_meta?['victimName'] ?? "Unknown Victim", style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                    Text("Blood Type: ${_meta?['bloodType'] ?? 'Unknown'}", style: const TextStyle(color: Colors.redAccent)),
                    const Divider(),
                    Text(timeStr, style: const TextStyle(color: Colors.grey)),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("Speed: ${((_location?['speed'] ?? 0) * 3.6).toStringAsFixed(1)} km/h"),
                        Text("Accuracy: ${(_location?['accuracy'] ?? 0).toStringAsFixed(0)}m"),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
