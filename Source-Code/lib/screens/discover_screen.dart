import 'dart:async';

import 'package:flutter/material.dart';

import '../data/repository.dart';
import '../models/dish.dart';
import '../state/app_state.dart';
import '../widgets/dish_card.dart';
import '../widgets/empty_state.dart';
import '../widgets/region_chip.dart';
import 'dish_detail_screen.dart';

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
        );
        final showSpotlight =
            state.query.trim().isEmpty && state.regionFilter == null;
        final spotlight = repository.dishOfTheDay(DateTime.now());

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
                      itemCount: repository.regions.length + 1,
                      itemBuilder: (context, index) {
                        if (index == 0) {
                          return Padding(
                            padding: const EdgeInsets.only(right: 8),
                            child: RegionChip(
                              label: 'All India',
                              selected: state.regionFilter == null,
                              accent: Theme.of(context).colorScheme.primary,
                              onSelected: () => state.setRegionFilter(null),
                            ),
                          );
                        }
                        final region = repository.regions[index - 1];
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
                  if (showSpotlight) ...<Widget>[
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
                  ],
                  const SizedBox(height: 22),
                  Text(
                    showSpotlight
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
            icon: const Icon(Icons.book_open_outlined),
            label: const Text('Read the story'),
          ),
        ],
      ),
    );
  }
}
