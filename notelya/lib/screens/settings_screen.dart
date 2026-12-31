import 'package:flutter/material.dart';

import '../services/settings_store.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final settings = SettingsStore.instance;

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: AnimatedBuilder(
        animation: settings,
        builder: (context, _) {
          return ListView(
            padding: const EdgeInsets.all(20),
            children: [
              Text('Personalize your experience', style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800)),
              const SizedBox(height: 6),
              Text('Choose appearance and text size for comfortable reading.', style: theme.textTheme.bodyMedium?.copyWith(color: colorScheme.onSurfaceVariant)),
              const SizedBox(height: 24),
              Text('Appearance', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800)),
              const SizedBox(height: 10),
              _SettingCard(
                child: Column(
                  children: [
                    RadioListTile<ThemeMode>(
                      value: ThemeMode.light,
                      groupValue: settings.themeMode,
                      onChanged: (v) => settings.setThemeMode(v!),
                      title: const Text('Light mode'),
                      secondary: const Icon(Icons.light_mode_outlined),
                    ),
                    RadioListTile<ThemeMode>(
                      value: ThemeMode.dark,
                      groupValue: settings.themeMode,
                      onChanged: (v) => settings.setThemeMode(v!),
                      title: const Text('Dark mode'),
                      secondary: const Icon(Icons.dark_mode_outlined),
                    ),
                    RadioListTile<ThemeMode>(
                      value: ThemeMode.system,
                      groupValue: settings.themeMode,
                      onChanged: (v) => settings.setThemeMode(v!),
                      title: const Text('System default'),
                      secondary: const Icon(Icons.settings_brightness_outlined),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              Text('Text size', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800)),
              const SizedBox(height: 10),
              _SettingCard(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('Adjustable text size', style: TextStyle(fontWeight: FontWeight.w600)),
                          Text('${(settings.textScale * 100).round()}%', style: TextStyle(color: colorScheme.primary, fontWeight: FontWeight.w700)),
                        ],
                      ),
                      Slider(
                        value: settings.textScale,
                        min: 0.9,
                        max: 1.3,
                        divisions: 4,
                        label: '${(settings.textScale * 100).round()}%',
                        onChanged: settings.setTextScale,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Preview: Discover India\'s culture and heritage with Notelya.',
                        style: theme.textTheme.bodyLarge?.copyWith(height: 1.5),
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        children: [
                          OutlinedButton(onPressed: () => settings.setTextScale(0.9), child: const Text('Small')),
                          OutlinedButton(onPressed: () => settings.setTextScale(1.0), child: const Text('Default')),
                          OutlinedButton(onPressed: () => settings.setTextScale(1.2), child: const Text('Large')),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _SettingCard extends StatelessWidget {
  final Widget child;
  const _SettingCard({required this.child});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: colorScheme.outlineVariant.withOpacity(0.45)),
      ),
      child: child,
    );
  }
}
