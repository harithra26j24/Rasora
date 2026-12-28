import 'dart:async';

import 'package:flutter/material.dart';

import '../data/repository.dart';
import '../models/region.dart';
import '../state/app_state.dart';
import '../widgets/dish_card.dart';
import 'dish_detail_screen.dart';

class RegionDetailScreen extends StatelessWidget {
  const RegionDetailScreen({
    super.key,
    required this.region,
    required this.state,
    required this.repository,
  });

  final Region region;
  final AppState state;
  final RasoraRepository repository;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final dishes = repository.dishesForRegion(region.id);

    return Scaffold(
      body: CustomScrollView(
        slivers: <Widget>[
          SliverAppBar(
            expandedHeight: 170,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: <Color>[
                      region.accent.withValues(alpha: 0.5),
                      scheme.primaryContainer,
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                alignment: Alignment.center,
                child: Icon(
                  Icons.terrain_outlined,
                  size: 64,
                  color: region.accent,
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    region.name,
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    region.states,
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      color: region.accent,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 14),
                  Text(region.intro, style: Theme.of(context).textTheme.bodyLarge),
                  const SizedBox(height: 16),
                  Text(
                    'STAPLES',
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      color: scheme.primary,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.2,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: <Widget>[
                      for (final staple in region.staples)
                        Chip(label: Text(staple)),
                    ],
                  ),
                  const SizedBox(height: 24),
                  Text(
                    'Signature dishes (${dishes.length})',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
            sliver: SliverList.separated(
              itemCount: dishes.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final dish = dishes[index];
                return DishCard(
                  dish: dish,
                  regionName: region.name,
                  isFavourite: state.isFavourite(dish.id),
                  onOpen: () => Navigator.of(context).push<void>(
                    MaterialPageRoute<void>(
                      builder: (_) => DishDetailScreen(
                        dish: dish,
                        regionName: region.name,
                        state: state,
                        repository: repository,
                      ),
                    ),
                  ),
                  onToggleFavourite: () =>
                      unawaited(state.toggleFavourite(dish.id)),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
