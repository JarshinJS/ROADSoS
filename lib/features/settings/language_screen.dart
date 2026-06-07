import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/settings_providers.dart';

/// A settings screen allowing the user to configure the application's locale/language.
///
/// Supports switching between English, Tamil, and Hindi, persisting the selection via Riverpod.
///
/// Example:
/// ```dart
/// Navigator.push(
///   context,
///   MaterialPageRoute(builder: (context) => const LanguageScreen()),
/// );
/// ```
class LanguageScreen extends ConsumerWidget {
  /// Creates a [LanguageScreen].
  ///
  /// The [key] parameter is used to configure the widget's key.
  const LanguageScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentLocale = ref.watch(localeNotifierProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Language')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _LanguageCard(
            label: "English",
            locale: const Locale('en'),
            selected: currentLocale.languageCode == 'en',
            onTap: () => ref.read(localeNotifierProvider.notifier).setLocale(const Locale('en')),
          ),
          const SizedBox(height: 12),
          _LanguageCard(
            label: "Tamil / மொழி",
            locale: const Locale('ta'),
            selected: currentLocale.languageCode == 'ta',
            onTap: () => ref.read(localeNotifierProvider.notifier).setLocale(const Locale('ta')),
          ),
          const SizedBox(height: 12),
          _LanguageCard(
            label: "Hindi / भाषा",
            locale: const Locale('hi'),
            selected: currentLocale.languageCode == 'hi',
            onTap: () => ref.read(localeNotifierProvider.notifier).setLocale(const Locale('hi')),
          ),
        ],
      ),
    );
  }
}

/// A card display selector for a specific language choice.
class _LanguageCard extends StatelessWidget {
  /// The user-facing display label for the language.
  final String label;

  /// The target [Locale] representation.
  final Locale locale;

  /// Indicates if this language selection is active.
  final bool selected;

  /// Tap callback execution handler.
  final VoidCallback onTap;

  /// Creates a [_LanguageCard].
  ///
  /// Parameters:
  /// - [label]: Display name text.
  /// - [locale]: Locale configuration instance.
  /// - [selected]: Active state selection flag.
  /// - [onTap]: Callback trigger when selected.
  const _LanguageCard({
    required this.label,
    required this.locale,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: selected ? colors.primary : Colors.grey.withValues(alpha: 0.2),
            width: selected ? 2 : 1,
          ),
          color: selected ? colors.primary.withValues(alpha: 0.05) : Colors.transparent,
        ),
        child: Row(
          children: [
            Text(label, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const Spacer(),
            if (selected) Icon(Icons.check_circle, color: colors.primary),
          ],
        ),
      ),
    );
  }
}
