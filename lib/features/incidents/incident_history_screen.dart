import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:timeago/timeago.dart' as timeago;
import '../../providers/database_providers.dart';
import '../../data/database/app_database.dart';

/// A screen that displays the history of all recorded incidents (automated/manual SOS, battery pings).
///
/// Listens to updates in the SQLite database and renders them. It also allows
/// the user to clear the history logs.
///
/// Example:
/// ```dart
/// Navigator.push(
///   context,
///   MaterialPageRoute(builder: (context) => const IncidentHistoryScreen()),
/// );
/// ```
class IncidentHistoryScreen extends ConsumerWidget {
  /// Creates an [IncidentHistoryScreen].
  ///
  /// The [key] parameter is used to configure the widget's key.
  const IncidentHistoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final incidentsAsync = ref.watch(incidentsDaoProvider).watchAllIncidents();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Incident History'),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_sweep),
            onPressed: () => _showClearDialog(context, ref),
          ),
        ],
      ),
      body: StreamBuilder<List<IncidentsTableData>>(
        stream: incidentsAsync,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          final incidents = snapshot.data ?? [];
          if (incidents.isEmpty) {
            return const _EmptyIncidentsState();
          }
          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: incidents.length,
            separatorBuilder: (_, __) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final incident = incidents[index];
              return _IncidentCard(incident: incident);
            },
          );
        },
      ),
    );
  }

  /// Displays a confirmation dialog before clearing all stored database records.
  ///
  /// Parameters:
  /// - [context]: Build context to show dialog.
  /// - [ref]: WidgetRef to perform clear database actions via Riverpod.
  void _showClearDialog(BuildContext context, WidgetRef ref) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Clear History'),
        content: const Text('Are you sure you want to delete all incident records? This cannot be undone.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('CANCEL')),
          TextButton(
            onPressed: () async {
              await ref.read(incidentsDaoProvider).clearAll();
              if (context.mounted) Navigator.pop(context);
            },
            child: const Text('CLEAR ALL', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}

/// A card widget representing a single database incident entry.
///
/// Parameters:
/// - [incident]: Data model for the incident to be displayed.
class _IncidentCard extends StatelessWidget {
  /// The incident record table row data.
  final IncidentsTableData incident;

  /// Creates a [_IncidentCard] widget.
  ///
  /// Parameters:
  /// - [incident]: The model instance to render.
  const _IncidentCard({required this.incident});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    IconData icon;
    Color color;
    String title;

    switch (incident.type) {
      case 'crash_auto':
        icon = Icons.auto_mode; color = Colors.red; title = "Auto Crash Alert";
        break;
      case 'crash_manual':
        icon = Icons.touch_app; color = Colors.orange; title = "Manual SOS Triggered";
        break;
      case 'battery_ping':
        icon = Icons.battery_alert; color = Colors.blue; title = "Battery Safety Ping";
        break;
      default:
        icon = Icons.info; color = Colors.grey; title = "Incident Record";
    }

    return Card(
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: color.withValues(alpha: 0.1),
          child: Icon(icon, color: color, size: 20),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Outcome: ${incident.outcome.toUpperCase()}"),
            Text(timeago.format(incident.timestamp), style: TextStyle(fontSize: 12, color: theme.hintColor)),
          ],
        ),
        isThreeLine: true,
      ),
    );
  }
}

/// A visual placeholder widget shown when no incidents exist in the database.
class _EmptyIncidentsState extends StatelessWidget {
  /// Creates a [_EmptyIncidentsState].
  const _EmptyIncidentsState();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.history, size: 64, color: Colors.grey.withValues(alpha: 0.5)),
          const SizedBox(height: 16),
          const Text("No incidents recorded", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          const Text("Stay safe — your emergency history will appear here.", style: TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }
}
