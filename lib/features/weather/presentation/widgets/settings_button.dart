import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../application/providers.dart';

class SettingsButton extends ConsumerWidget {
  const SettingsButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return IconButton(
      icon: const Icon(Icons.settings),
      onPressed: () {
        _showSettingsBottomSheet(context, ref);
      },
    );
  }

  void _showSettingsBottomSheet(BuildContext context, WidgetRef ref) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => DraggableScrollableSheet(
        initialChildSize: 0.6,
        maxChildSize: 0.9,
        minChildSize: 0.3,
        expand: false,
        builder: (context, scrollController) => SingleChildScrollView(
          controller: scrollController,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Center(
                  child: SizedBox(
                    width: 40,
                    height: 4,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        color: Colors.grey,
                        borderRadius: BorderRadius.all(Radius.circular(2)),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  'Settings',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 24),
                _buildThemeSection(context, ref),
                const SizedBox(height: 24),
                _buildLanguageSection(context, ref),
                const SizedBox(height: 24),
                _buildAutoRefreshSection(context, ref),
                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildThemeSection(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(appThemeModeProvider);
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Theme',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 12),
        themeMode.when(
          data: (mode) => _buildThemeOptions(context, ref, mode),
          loading: () => const CircularProgressIndicator(),
          error: (_, __) => const Text('Error loading theme'),
        ),
      ],
    );
  }

  Widget _buildThemeOptions(BuildContext context, WidgetRef ref, ThemeMode currentMode) {
    return Column(
      children: [
        _buildThemeOption(
          context: context,
          title: 'Light',
          subtitle: 'Light theme',
          isSelected: currentMode == ThemeMode.light,
          onTap: () {
            ref.read(appThemeModeProvider.notifier).setThemeMode(ThemeMode.light);
          },
        ),
        _buildThemeOption(
          context: context,
          title: 'Dark',
          subtitle: 'Dark theme',
          isSelected: currentMode == ThemeMode.dark,
          onTap: () {
            ref.read(appThemeModeProvider.notifier).setThemeMode(ThemeMode.dark);
          },
        ),
        _buildThemeOption(
          context: context,
          title: 'System',
          subtitle: 'Follow system theme',
          isSelected: currentMode == ThemeMode.system,
          onTap: () {
            ref.read(appThemeModeProvider.notifier).setThemeMode(ThemeMode.system);
          },
        ),
      ],
    );
  }

  Widget _buildThemeOption({
    required BuildContext context,
    required String title,
    required String subtitle,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return ListTile(
      title: Text(title),
      subtitle: Text(subtitle),
      trailing: isSelected ? const Icon(Icons.check, color: Colors.blue) : null,
      onTap: onTap,
      contentPadding: EdgeInsets.zero,
    );
  }

  Widget _buildLanguageSection(BuildContext context, WidgetRef ref) {
    final locale = ref.watch(appLocaleProvider);
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Language',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 12),
        locale.when(
          data: (currentLocale) => _buildLanguageOptions(context, ref, currentLocale),
          loading: () => const CircularProgressIndicator(),
          error: (_, __) => const Text('Error loading language'),
        ),
      ],
    );
  }

  Widget _buildLanguageOptions(BuildContext context, WidgetRef ref, Locale currentLocale) {
    return Column(
      children: [
        _buildLanguageOption(
          context: context,
          title: 'English',
          subtitle: 'English',
          isSelected: currentLocale.languageCode == 'en',
          onTap: () {
            ref.read(appLocaleProvider.notifier).setLocale(const Locale('en'));
          },
        ),
        _buildLanguageOption(
          context: context,
          title: 'Español',
          subtitle: 'Spanish',
          isSelected: currentLocale.languageCode == 'es',
          onTap: () {
            ref.read(appLocaleProvider.notifier).setLocale(const Locale('es'));
          },
        ),
      ],
    );
  }

  Widget _buildLanguageOption({
    required BuildContext context,
    required String title,
    required String subtitle,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return ListTile(
      title: Text(title),
      subtitle: Text(subtitle),
      trailing: isSelected ? const Icon(Icons.check, color: Colors.blue) : null,
      onTap: onTap,
      contentPadding: EdgeInsets.zero,
    );
  }

  Widget _buildAutoRefreshSection(BuildContext context, WidgetRef ref) {
    final autoRefresh = ref.watch(appWeatherAutoRefreshProvider);
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Auto Refresh',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 12),
        SwitchListTile(
          title: const Text('Auto refresh weather'),
          subtitle: const Text('Automatically refresh weather data every 10 minutes'),
          value: autoRefresh,
          onChanged: (value) {
            ref.read(appWeatherAutoRefreshProvider.notifier).toggleAutoRefresh();
          },
          contentPadding: EdgeInsets.zero,
        ),
      ],
    );
  }
}
