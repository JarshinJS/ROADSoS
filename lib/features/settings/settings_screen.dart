import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

/// A master settings screen aggregating configuration paths.
///
/// Organized into Personal Safety, Device & Detection, and App Settings.
///
/// Example:
/// ```dart
/// Navigator.push(
///   context,
///   MaterialPageRoute(builder: (context) => const SettingsScreen()),
/// );
/// ```
class SettingsScreen extends ConsumerWidget {
  /// Creates a [SettingsScreen].
  ///
  /// The [key] parameter is used to configure the widget's key.
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 24)),
        backgroundColor: Colors.black,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(vertical: 8),
        children: [
          const _SectionHeader(title: 'Personal Safety'),
          _SettingsTile(
            icon: Icons.person_outline,
            color: Colors.blue,
            title: 'Medical Profile',
            onTap: () => context.push('/settings/medical'),
          ),
          _SettingsTile(
            icon: Icons.contacts_outlined,
            color: Colors.green,
            title: 'Emergency Contacts',
            onTap: () => context.push('/settings/contacts'),
          ),
          const _SectionHeader(title: 'Device & Detection'),
          _SettingsTile(
            icon: Icons.flash_on_outlined,
            color: Colors.orange,
            title: 'Crash Detection',
            onTap: () => context.push('/settings/crash'),
          ),
          _SettingsTile(
            icon: Icons.battery_alert_outlined,
            color: Colors.red,
            title: 'Battery Safety Ping',
            onTap: () => context.push('/settings/battery'),
          ),
          const _SectionHeader(title: 'App Settings'),
          _SettingsTile(
            icon: Icons.language_outlined,
            color: Colors.purple,
            title: 'Language',
            onTap: () => context.push('/settings/language'),
          ),
          _SettingsTile(
            icon: Icons.info_outline,
            color: Colors.grey,
            title: 'About ROADSoS',
            onTap: () {
              // Show about
            },
          ),
        ],
      ),
    );
  }
}

/// A section heading separator widget.
class _SectionHeader extends StatelessWidget {
  /// The section header title text.
  final String title;

  /// Creates a [_SectionHeader] widget.
  ///
  /// Parameters:
  /// - [title]: Text description of the section.
  const _SectionHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 32, 16, 12),
      child: Text(
        title.toUpperCase(),
        style: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w900,
          color: Color(0xFF666666),
          letterSpacing: 1.5,
        ),
      ),
    );
  }
}

/// A standard settings row listing option details.
class _SettingsTile extends StatelessWidget {
  /// The icon representing this settings option.
  final IconData icon;

  /// The icon color accent.
  final Color color;

  /// The title text of the settings option.
  final String title;

  /// Tap callback execution handler.
  final VoidCallback onTap;

  /// Creates a [_SettingsTile].
  ///
  /// Parameters:
  /// - [icon]: Icon image data.
  /// - [color]: Accent color.
  /// - [title]: Setting label text.
  /// - [onTap]: Handle taps event.
  const _SettingsTile({
    required this.icon,
    required this.color,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: () {
        HapticFeedback.lightImpact();
        onTap();
      },
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
      leading: Icon(icon, color: color, size: 24),
      title: Text(
        title, 
        style: const TextStyle(
          fontWeight: FontWeight.w600, 
          fontSize: 16,
          color: Colors.white,
        )
      ),
      trailing: const Icon(Icons.chevron_right, size: 20, color: Color(0xFF444444)),
    );
  }
}
