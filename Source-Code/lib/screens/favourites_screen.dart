import 'dart:async';

import 'package:flutter/material.dart';

import '../data/repository.dart';
import '../state/app_state.dart';
import '../widgets/dish_card.dart';
import '../widgets/empty_state.dart';
import 'dish_detail_screen.dart';

class FavouritesScreen extends StatelessWidget {
  const FavouritesScreen({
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
        final favourites = state.favourites;
        final dishes = repository.dishes
            .where((dish) => favourites.contains(dish.id))
            .toList(growable: false);

        if (dishes.isEmpty) {
          return const Center(
            child: EmptyState(
              icon: Icons.favorite_border,
              title: 'No favourites yet',
              message:
                  'Open any dish and tap Save to favourites to keep your own offline collection.',
            ),
          );
        }

        return LayoutBuilder(
          builder: (context, constraints) {
            final columns = constraints.maxWidth >= 720 ? 2 : 1;
            const spacing = 12.0;
            const padding = 16.0;
            final cardWidth =
                (constraints.maxWidth -
                    2 * padding -
                    spacing * (columns - 1)) /
                columns;

            return SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(padding, 12, padding, 32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    '${dishes.length} saved ${dishes.length == 1 ? 'dish' : 'dishes'}',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: spacing,
                    runSpacing: spacing,
                    children: <Widget>[
                      for (final dish in dishes)
                        SizedBox(
                          width: cardWidth,
                          child: DishCard(
                            dish: dish,
                            regionName:
                                repository.regionById(dish.regionId)?.name ??
                                'India',
                            isFavourite: true,
                            onOpen: () => Navigator.of(context).push<void>(
                              MaterialPageRoute<void>(
                                builder: (_) => DishDetailScreen(
                                  dish: dish,
                                  regionName:
                                      repository.regionById(dish.regionId)
                                          ?.name ??
                                      'India',
                                  state: state,
                                  repository: repository,
                                ),
                              ),
                            ),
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
}
