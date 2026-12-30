import 'dart:async';

import 'package:flutter/material.dart';

import '../data/repository.dart';
import '../models/dish.dart';
import '../state/app_state.dart';
import '../widgets/dish_card.dart';
import '../widgets/empty_state.dart';
import '../widgets/region_chip.dart';
import 'dish_detail_screen.dart';
import 'festivals_screen.dart';
import 'healthy_foods_screen.dart';
import 'millets_screen.dart';
import 'regional_varieties_screen.dart';
import 'street_foods_screen.dart';
import 'sweets_screen.dart';

class DiscoverScreen extends StatelessWidget {
  const DiscoverScreen({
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
        final results = repository.search(
          state.query,
          regionId: state.regionFilter,
          stateFilter: state.stateFilter,
        );
        final isUnfiltered =
            state.query.trim().isEmpty &&
            state.regionFilter == null &&
            state.stateFilter == null;
        final spotlight = repository.dishOfTheDay(DateTime.now());
        final tamilNaduCount = repository.dishesForState('Tamil Nadu').length;

        return LayoutBuilder(
          builder: (context, constraints) {
            final columns = constraints.maxWidth >= 720 ? 2 : 1;
            final spacing = 12.0;
            final outerPadding = 16.0;
            final cardWidth =
                (constraints.maxWidth -
                    2 * outerPadding -
                    spacing * (columns - 1)) /
                columns;

            return SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  TextField(
                    onChanged: state.setQuery,
                    decoration: InputDecoration(
                      hintText: 'Search dishes, regions or occasions...',
                      prefixIcon: const Icon(Icons.search),
                      suffixIcon: state.query.isEmpty
                          ? null
                          : IconButton(
                              onPressed: () => state.setQuery(''),
                              icon: const Icon(Icons.close),
                              tooltip: 'Clear search',
                            ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  SizedBox(
                    height: 44,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: repository.regions.length + 2,
                      itemBuilder: (context, index) {
                        if (index == 0) {
                          return Padding(
                            padding: const EdgeInsets.only(right: 8),
                            child: RegionChip(
                              label: 'All India',
                              selected: isUnfiltered,
                              accent: Theme.of(context).colorScheme.primary,
                              onSelected: () => state.setRegionFilter(null),
                            ),
                          );
                        }
                        if (index == 1) {
                          return Padding(
                            padding: const EdgeInsets.only(right: 8),
                            child: RegionChip(
                              label: 'Tamil Nadu',
                              selected: state.stateFilter == 'Tamil Nadu',
                              accent: const Color(0xFF1F7A6C),
                              onSelected: () => state.setStateFilter('Tamil Nadu'),
                            ),
                          );
                        }
                        final region = repository.regions[index - 2];
                        return Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: RegionChip(
                            label: region.name,
                            selected: state.regionFilter == region.id,
                            accent: region.accent,
                            onSelected: () => state.setRegionFilter(region.id),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 10,
                    runSpacing: 8,
                    children: <Widget>[
                      OutlinedButton.icon(
                        onPressed: () => Navigator.of(context).push<void>(
                          MaterialPageRoute<void>(
                            builder: (_) => StreetFoodsScreen(
                              state: state,
                              repository: repository,
                            ),
                          ),
                        ),
                        icon: const Icon(Icons.storefront_outlined),
                        label: const Text('Street foods'),
                      ),
                      OutlinedButton.icon(
                        onPressed: () => Navigator.of(context).push<void>(
                          MaterialPageRoute<void>(
                            builder: (_) => MilletsScreen(
                              state: state,
                              repository: repository,
                            ),
                          ),
                        ),
                        icon: const Icon(Icons.grain_outlined),
                        label: const Text('Millet foods'),
                      ),
                      OutlinedButton.icon(
                        onPressed: () => Navigator.of(context).push<void>(
                          MaterialPageRoute<void>(
                            builder: (_) => RegionalVarietiesScreen(
                              state: state,
                              repository: repository,
                            ),
                          ),
                        ),
                        icon: const Icon(Icons.public_outlined),
                        label: const Text('Regional varieties'),
                      ),
                      OutlinedButton.icon(
                        onPressed: () => Navigator.of(context).push<void>(
                          MaterialPageRoute<void>(
                            builder: (_) => FestivalsScreen(
                              state: state,
                              repository: repository,
                            ),
                          ),
                        ),
                        icon: const Icon(Icons.celebration_outlined),
                        label: const Text('Festival specials'),
                      ),
                      OutlinedButton.icon(
                        onPressed: () => Navigator.of(context).push<void>(
                          MaterialPageRoute<void>(
                            builder: (_) => SweetsScreen(
                              state: state,
                              repository: repository,
                            ),
                          ),
                        ),
                        icon: const Icon(Icons.cake_outlined),
                        label: const Text('Traditional sweets'),
                      ),
                    ],
                  ),
                  if (isUnfiltered) ...<Widget>[
                    const SizedBox(height: 20),
                    _SpotlightCard(
                      dish: spotlight,
                      regionName:
                          repository.regionById(spotlight.regionId)?.name ??
                          'India',
                      onOpen: () => _openDish(
                        context,
                        spotlight,
                        repository,
                        state,
                      ),
                    ),
                    const SizedBox(height: 14),
                    _TamilNaduSpotlight(
                      count: tamilNaduCount,
                      onOpen: () => state.setStateFilter('Tamil Nadu'),
                    ),
                    const SizedBox(height: 14),
                    _HealthySpotlight(
                      onOpen: () => Navigator.of(context).push<void>(
                        MaterialPageRoute<void>(
                          builder: (_) => HealthyFoodsScreen(
                            state: state,
                            repository: repository,
                          ),
                        ),
                      ),
                    ),
                  ],
                  const SizedBox(height: 22),
                  Text(
                    isUnfiltered
                        ? 'Explore the catalogue'
                        : '${results.length} ${results.length == 1 ? 'dish' : 'dishes'} found',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  if (results.isEmpty)
                    const EmptyState(
                      icon: Icons.search_off,
                      title: 'No dishes found',
                      message:
                          'Try another keyword or clear the region filter to see the full catalogue.',
                    )
                  else
                    Wrap(
                      spacing: spacing,
                      runSpacing: spacing,
                      children: <Widget>[
                        for (final dish in results)
                          SizedBox(
                            width: cardWidth,
                            child: DishCard(
                              dish: dish,
                              regionName:
                                  repository.regionById(dish.regionId)?.name ??
                                  'India',
                              isFavourite: state.isFavourite(dish.id),
                              onOpen: () =>
                                  _openDish(context, dish, repository, state),
                              onToggleFavourite: () =>
                                  unawaited(state.toggleFavourite(dish.id)),
                            ),
                          ),
                      ],
                    ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  static Future<void> _openDish(
    BuildContext context,
    Dish dish,
    RasoraRepository repository,
    AppState state,
  ) {
    return Navigator.of(context).push<void>(
      MaterialPageRoute<void>(
        builder: (_) => DishDetailScreen(
          dish: dish,
          regionName: repository.regionById(dish.regionId)?.name ?? 'India',
          state: state,
          repository: repository,
        ),
      ),
    );
  }
}

class _SpotlightCard extends StatelessWidget {
  const _SpotlightCard({
    required this.dish,
    required this.regionName,
    required this.onOpen,
  });

  final Dish dish;
  final String regionName;
  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: LinearGradient(
          colors: <Color>[
            dish.accent.withValues(alpha: 0.22),
            scheme.primaryContainer,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        border: Border.all(color: dish.accent.withValues(alpha: 0.35)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              Icon(Icons.auto_awesome, size: 16, color: dish.accent),
              const SizedBox(width: 6),
              Text(
                'DISH OF THE DAY',
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: dish.accent,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.2,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            dish.name,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            '${dish.transliteration}  •  $regionName',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: scheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 10),
          Text(dish.summary, style: Theme.of(context).textTheme.bodyLarge),
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: onOpen,
            icon: const Icon(Icons.menu_book_outlined),
            label: const Text('Read the story'),
          ),
        ],
      ),
    );
  }
}

class _TamilNaduSpotlight extends StatelessWidget {
  const _TamilNaduSpotlight({required this.count, required this.onOpen});

  final int count;
  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    const accent = Color(0xFF1F7A6C);
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: accent.withValues(alpha: 0.1),
        border: Border.all(color: accent.withValues(alpha: 0.3)),
      ),
      child: Row(
        children: <Widget>[
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  'FOCUS: TAMIL NADU',
                  style: Theme.of(context).textTheme.labelLarge?.copyWith(
                    color: accent,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'From Chettinad spice to filter coffee',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '$count famous dishes, including temple classics and Chennai favourites',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          FilledButton.icon(
            onPressed: onOpen,
            icon: const Icon(Icons.arrow_forward),
            label: const Text('Explore'),
          ),
        ],
      ),
    );
  }
}

class _HealthySpotlight extends StatelessWidget {
  const _HealthySpotlight({required this.onOpen});

  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context) {
    const accent = Color(0xFF2F855A);
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: accent.withValues(alpha: 0.1),
        border: Border.all(color: accent.withValues(alpha: 0.3)),
      ),
      child: Row(
        children: <Widget>[
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  'HEALTHY TRADITIONAL FOODS',
                  style: Theme.of(context).textTheme.labelLarge?.copyWith(
                    color: accent,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Fermented, lentil-rich and light',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Everyday dishes built on greens, pulses, steaming and gentle spices.',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          FilledButton.icon(
            onPressed: onOpen,
            icon: const Icon(Icons.arrow_forward),
            label: const Text('Discover'),
          ),
        ],
      ),
    );
  }
}
