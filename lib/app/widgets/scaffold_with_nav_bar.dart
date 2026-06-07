import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../providers/sos_provider.dart';

/// A shell layout widget that wraps nested routes with a navigation bar or rail.
///
/// Automatically switches between a bottom [NavigationBar] (mobile) and a
/// [NavigationRail] (tablet/wider screens). It also displays a persistent,
/// easily accessible global SOS floating action button (except on the CPR Guide tab).
///
/// Example:
/// ```dart
/// ScaffoldWithNavBar(
///   child: const HomeScreen(),
/// );
/// ```
class ScaffoldWithNavBar extends ConsumerStatefulWidget {
  /// The nested page/route to display inside the scaffold.
  final Widget child;

  /// Creates a [ScaffoldWithNavBar].
  ///
  /// Parameters:
  /// - [child]: The content to display inside the scaffold.
  /// - [key]: Optional key for the widget.
  const ScaffoldWithNavBar({required this.child, super.key});

  @override
  ConsumerState<ScaffoldWithNavBar> createState() => _ScaffoldWithNavBarState();
}

class _ScaffoldWithNavBarState extends ConsumerState<ScaffoldWithNavBar> {
  static const _destinations = [
    NavigationDestination(
      icon: Icon(Icons.home_outlined),
      selectedIcon: Icon(Icons.home),
      label: 'Home',
    ),
    NavigationDestination(
      icon: Icon(Icons.map_outlined),
      selectedIcon: Icon(Icons.map),
      label: 'Map',
    ),
    NavigationDestination(
      icon: Icon(Icons.medical_services_outlined),
      selectedIcon: Icon(Icons.medical_services),
      label: 'CPR Guide',
    ),
    NavigationDestination(
      icon: Icon(Icons.settings_outlined),
      selectedIcon: Icon(Icons.settings),
      label: 'Settings',
    ),
  ];

  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final isTablet = MediaQuery.of(context).size.width >= 600;
    final isCprTab = _currentIndex == 2;

    final navBar = NavigationBar(
      selectedIndex: _currentIndex,
      onDestinationSelected: (i) {
        HapticFeedback.lightImpact();
        setState(() => _currentIndex = i);
        switch (i) {
          case 0: context.go('/home');
          case 1: context.go('/map');
          case 2: context.go('/cpr-guide');
          case 3: context.go('/settings');
        }
      },
      destinations: _destinations,
    );

    final sosFab = GestureDetector(
      onTap: () {
        HapticFeedback.heavyImpact();
        ref.read(sosOrchestratorNotifierProvider.notifier).trigger();
      },
      child: Container(
        width: 80, height: 80,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: const Color(0xFFFF4B4B),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFFFF4B4B).withValues(alpha: 0.4),
              blurRadius: 20,
              spreadRadius: 5,
            )
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'SOS',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w900,
                color: Colors.white,
                letterSpacing: 1.0,
              ),
            ),
            const SizedBox(height: 4),
            Container(
              width: 4, height: 4,
              decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
            ),
          ],
        ),
      ),
    );

    if (isTablet) {
      return Scaffold(
        body: Row(
          children: [
            NavigationRail(
              selectedIndex: _currentIndex,
              onDestinationSelected: (i) {
                HapticFeedback.lightImpact();
                setState(() => _currentIndex = i);
              },
              destinations: _destinations.map((d) => NavigationRailDestination(
                icon: d.icon,
                selectedIcon: d.selectedIcon,
                label: Text(d.label),
              )).toList(),
            ),
            Expanded(child: SafeArea(child: widget.child)),
          ],
        ),
        floatingActionButton: isCprTab ? null : sosFab,
        floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      );
    }

    return Scaffold(
      body: widget.child,
      bottomNavigationBar: navBar,
      floatingActionButton: isCprTab ? null : Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: sosFab,
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }
}
