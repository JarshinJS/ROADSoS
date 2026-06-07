import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../providers/sos_provider.dart';
import '../../providers/battery_provider.dart';
import '../../providers/medical_profile_provider.dart';
import '../../providers/contacts_provider.dart';
import '../../domain/models/sos_state.dart';

/// The main dashboard screen of the ROADSoS application.
///
/// Displays device status, features health checks, quick emergency action cards,
/// and shortcuts to other settings modules.
///
/// Example:
/// ```dart
/// context.go('/home');
/// ```
class HomeScreen extends ConsumerWidget {
  /// Creates a [HomeScreen].
  ///
  /// The [key] parameter is used to configure the widget's key.
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final sosState = ref.watch(sosOrchestratorNotifierProvider);

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            const Text('ROADSoS', style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 0.5)),
            const SizedBox(width: 8),
            Container(
              width: 10,
              height: 10,
              decoration: const BoxDecoration(
                color: Colors.green,
                shape: BoxShape.circle,
              ),
            ),
          ],
        ),
        actions: [
          const _BatteryIndicatorWidget(),
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () => context.push('/settings'),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: CustomScrollView(
        slivers: [
          if (sosState.status == SosStatus.active)
            SliverToBoxAdapter(
              child: _SosActiveBanner(
                onCancel: () => ref.read(sosOrchestratorNotifierProvider.notifier).cancel(),
              ),
            ),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
            sliver: SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Safety Dashboard",
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 20),
                  GridView.count(
                    crossAxisCount: 2,
                    childAspectRatio: 1.3,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    mainAxisSpacing: 16,
                    crossAxisSpacing: 16,
                    children: [
                      _StatusCard(
                        icon: Icons.flash_on,
                        title: "Crash Detection",
                        subtitle: "Active",
                        statusColor: Colors.green,
                        onTap: () => context.push('/settings/crash'),
                      ),
                      _StatusCard(
                        icon: Icons.person,
                        title: "Medical Profile",
                        subtitle: ref.watch(medicalProfileCompletenessProvider) == 1.0 
                          ? "Complete" : "Incomplete",
                        statusColor: ref.watch(medicalProfileCompletenessProvider) == 1.0 
                          ? Colors.green : Colors.orange,
                        onTap: () => context.push('/settings/medical'),
                      ),
                      _StatusCard(
                        icon: Icons.contacts,
                        title: "Emergency Contacts",
                        subtitle: "${ref.watch(contactsCountProvider)} Added",
                        statusColor: ref.watch(contactsCountProvider) > 0 
                          ? Colors.green : Colors.red,
                        onTap: () => context.push('/settings/contacts'),
                      ),
                      _StatusCard(
                        icon: Icons.battery_alert,
                        title: "Battery Ping",
                        subtitle: "Monitoring",
                        statusColor: Colors.green,
                        onTap: () => context.push('/settings/battery'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 32),
                  const Text(
                    "Quick Actions",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: _QuickActionButton(
                          onPressed: () {
                            HapticFeedback.lightImpact();
                            context.push('/map?filter=hospital');
                          },
                          icon: Icons.local_hospital,
                          label: "Hospital",
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: _QuickActionButton(
                          onPressed: () {
                            HapticFeedback.lightImpact();
                            context.push('/map?filter=police');
                          },
                          icon: Icons.local_police,
                          label: "Police",
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// A button widget representing a quick action shortcut on the dashboard.
class _QuickActionButton extends StatelessWidget {
  /// Callback triggered when this button is pressed.
  final VoidCallback onPressed;

  /// The icon representing the target action category.
  final IconData icon;

  /// The display text label of the action.
  final String label;

  /// Creates a [_QuickActionButton].
  ///
  /// Parameters:
  /// - [onPressed]: The callback action on tap.
  /// - [icon]: Icon image data.
  /// - [label]: The textual button label.
  const _QuickActionButton({
    required this.onPressed,
    required this.icon,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 16),
        side: const BorderSide(color: Color(0xFF333333)),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 20, color: const Color(0xFFFF4B4B)),
          const SizedBox(width: 10),
          Text(label, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: Colors.white)),
        ],
      ),
    );
  }
}

/// A high-priority banner notifying that the emergency SOS sharing mode is active.
class _SosActiveBanner extends StatelessWidget {
  /// Callback execution handler when the user cancels the active SOS broadcasts.
  final VoidCallback onCancel;

  /// Creates a [_SosActiveBanner].
  ///
  /// Parameters:
  /// - [onCancel]: The callback to abort the active SOS session.
  const _SosActiveBanner({required this.onCancel});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFFF4B4B),
        borderRadius: BorderRadius.circular(16),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          const Icon(Icons.warning, color: Colors.white),
          const SizedBox(width: 12),
          const Expanded(
            child: Text(
              "SOS ACTIVE — Live sharing ON",
              style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            ),
          ),
          TextButton(
            onPressed: onCancel,
            child: const Text("CANCEL", style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900)),
          ),
        ],
      ),
    );
  }
}

/// An informative card displaying the health status of a specific feature.
class _StatusCard extends StatelessWidget {
  /// The icon representing the feature category.
  final IconData icon;

  /// The display title of the feature category.
  final String title;

  /// The subtitle text showing current status detail.
  final String subtitle;

  /// Semantic color dot indicator representation (e.g. green for OK, red/orange for warning).
  final Color statusColor;

  /// Action callback triggered upon tapping this status card.
  final VoidCallback onTap;

  /// Creates a [_StatusCard].
  ///
  /// Parameters:
  /// - [icon]: Icon image data.
  /// - [title]: Main feature name.
  /// - [subtitle]: Current feature status text.
  /// - [statusColor]: Status dot color representation.
  /// - [onTap]: Callback trigger when card is clicked.
  const _StatusCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.statusColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Icon(icon, size: 28, color: const Color(0xFFFF4B4B)),
                  Container(
                    width: 10, height: 10,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle, 
                      color: statusColor,
                      boxShadow: [
                        BoxShadow(color: statusColor.withValues(alpha: 0.5), blurRadius: 4, spreadRadius: 1)
                      ]
                    ),
                  ),
                ],
              ),
              const Spacer(),
              Text(title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.white)),
              const SizedBox(height: 4),
              Text(subtitle, style: const TextStyle(fontSize: 12, color: Color(0xFF9E9E9E))),
            ],
          ),
        ),
      ),
    );
  }
}

/// A custom widget reflecting the user's real-time battery status in the app bar.
class _BatteryIndicatorWidget extends ConsumerWidget {
  /// Creates a [_BatteryIndicatorWidget].
  const _BatteryIndicatorWidget();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final level = ref.watch(batteryLevelProvider).valueOrNull ?? 100;
    
    IconData icon;
    Color color;
    if (level < 15) {
      icon = Icons.battery_0_bar; color = Colors.red;
    } else if (level < 30) {
      icon = Icons.battery_2_bar; color = Colors.orange;
    } else if (level < 70) {
      icon = Icons.battery_4_bar; color = Colors.blue;
    } else {
      icon = Icons.battery_full; color = Colors.green;
    }

    return Semantics(
      label: 'Battery at $level percent',
      child: Row(
        children: [
          Text('$level%', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: color)),
          Icon(icon, size: 20, color: color),
        ],
      ),
    );
  }
}
