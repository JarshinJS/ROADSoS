import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import '../../providers/settings_providers.dart';

/// A screen that guides new users through the initial onboarding steps.
///
/// Showcases core features (Automatic Crash Detection, Instant SOS, settings/permissions)
/// and updates the onboarding notifier to bypass onboarding on future launches.
///
/// Example:
/// ```dart
/// OnboardingScreen();
/// ```
class OnboardingScreen extends ConsumerStatefulWidget {
  /// Creates an [OnboardingScreen].
  ///
  /// The [key] parameter is used to configure the widget's key.
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Stack(
          children: [
            PageView(
              controller: _pageController,
              onPageChanged: (i) => setState(() => _currentPage = i),
              children: const [
                _OnboardingPage(
                  title: "Welcome to ROADSoS",
                  subtitle: "Your silent guardian on the road. We help you in emergencies when every second counts.",
                  icon: Icons.shield,
                ),
                _OnboardingPage(
                  title: "Automatic Crash Detection",
                  subtitle: "Using advanced sensors, we detect accidents and can automatically alert emergency services.",
                  icon: Icons.sensors,
                ),
                _OnboardingPage(
                  title: "Instant SOS",
                  subtitle: "One tap to alert your loved ones and the nearest ambulance with your live location.",
                  icon: Icons.emergency,
                ),
                _OnboardingPage(
                  title: "Setup & Permissions",
                  subtitle: "We need location, SMS, and sensor access to keep you safe.",
                  icon: Icons.settings,
                ),
              ],
            ),
            Positioned(
              bottom: 40,
              left: 24,
              right: 24,
              child: Column(
                children: [
                  SmoothPageIndicator(
                    controller: _pageController,
                    count: 4,
                    effect: const ScrollingDotsEffect(
                      activeDotColor: Color(0xFFFF4B4B),
                      dotColor: Color(0xFF333333),
                      dotHeight: 8,
                      dotWidth: 8,
                    ),
                  ),
                  const SizedBox(height: 48),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      if (_currentPage < 3)
                        TextButton(
                          onPressed: () => _pageController.jumpToPage(3),
                          child: const Text("SKIP", style: TextStyle(color: Color(0xFF666666), fontWeight: FontWeight.bold)),
                        )
                      else
                        const SizedBox(width: 80),
                      
                      if (_currentPage < 3)
                        SizedBox(
                          width: 120,
                          height: 56,
                          child: ElevatedButton(
                            onPressed: () {
                              _pageController.nextPage(
                                duration: const Duration(milliseconds: 300),
                                curve: Curves.easeInOut,
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFFFF4B4B),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                            ),
                            child: const Text("NEXT", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                          ),
                        )
                      else
                        Expanded(
                          child: SizedBox(
                            height: 56,
                            child: ElevatedButton(
                              onPressed: () async {
                                await ref.read(onboardingNotifierProvider.notifier).markComplete();
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFFFF4B4B),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                              ),
                              child: const Text("GET STARTED", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                            ),
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// A widget representing a single sliding page inside the onboarding flow.
class _OnboardingPage extends StatelessWidget {
  /// The main heading text of the page.
  final String title;

  /// Detailed description text of the page.
  final String subtitle;

  /// The illustrative icon to show.
  final IconData icon;

  /// Creates an [_OnboardingPage].
  ///
  /// Parameters:
  /// - [title]: Page header text.
  /// - [subtitle]: Page explanation paragraph text.
  /// - [icon]: Icon image data.
  const _OnboardingPage({
    required this.title,
    required this.subtitle,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 40.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 100, color: const Color(0xFFFF4B4B)),
          const SizedBox(height: 60),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w900, color: Colors.white),
          ),
          const SizedBox(height: 20),
          Text(
            subtitle,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 16, color: Color(0xFF9E9E9E), height: 1.5),
          ),
          const SizedBox(height: 120), // Space for indicator and buttons
        ],
      ),
    );
  }
}
