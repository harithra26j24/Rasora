import 'dart:async';

import 'package:flutter/material.dart';

import '../data/repository.dart';
import '../state/app_state.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({
    super.key,
    required this.state,
    required this.repository,
  });

  final AppState state;
  final RasoraRepository repository;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: state,
      builder: (context, _) {
        final scheme = Theme.of(context).colorScheme;
        return ListView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
          children: <Widget>[
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      'Rasora',
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: scheme.primary,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Discover traditional foods of India — their regional origins, ingredients and cultural stories.',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      '${repository.dishes.length} dishes across ${repository.regions.length} regions, available completely offline.',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'APPEARANCE',
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                fontWeight: FontWeight.bold,
                letterSpacing: 1.2,
                color: scheme.primary,
              ),
            ),
            const SizedBox(height: 8),
            Card(
              child: Column(
                children: <Widget>[
                  for (final option in <(ThemeMode, String, IconData)>[
                    (ThemeMode.system, 'Follow system', Icons.brightness_auto),
                    (ThemeMode.light, 'Light', Icons.light_mode_outlined),
                    (ThemeMode.dark, 'Dark', Icons.dark_mode_outlined),
                  ])
                    RadioListTile<ThemeMode>(
                      value: option.$1,
                      groupValue: state.themeMode,
                      onChanged: (mode) {
                        if (mode != null) unawaited(state.setThemeMode(mode));
                      },
                      title: Text(option.$2),
                      secondary: Icon(option.$3),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'YOUR DATA',
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                fontWeight: FontWeight.bold,
                letterSpacing: 1.2,
                color: scheme.primary,
              ),
            ),
            const SizedBox(height: 8),
            ListTile(
              leading: const Icon(Icons.offline_bolt_outlined),
              title: const Text('Offline-first'),
              subtitle: const Text(
                'Favourites and appearance settings are stored only on this device. No account or network needed.',
              ),
            ),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              onPressed: state.favourites.isEmpty
                  ? null
                  : () async {
                      final confirmed = await showDialog<bool>(
                        context: context,
                        builder: (dialogContext) => AlertDialog(
                          title: const Text('Clear favourites?'),
                          content: const Text(
                            'This removes all saved dishes from this device.',
                          ),
                          actions: <Widget>[
                            TextButton(
                              onPressed: () =>
                                  Navigator.of(dialogContext).pop(false),
                              child: const Text('Cancel'),
                            ),
                            FilledButton(
                              onPressed: () =>
                                  Navigator.of(dialogContext).pop(true),
                              child: const Text('Clear'),
                            ),
                          ],
                        ),
                      );
                      if (confirmed == true) {
                        await state.clearFavourites();
                      }
                    },
              icon: const Icon(Icons.delete_outline),
              label: const Text('Clear saved favourites'),
            ),
          ],
        );
      },
    );
  }
}
