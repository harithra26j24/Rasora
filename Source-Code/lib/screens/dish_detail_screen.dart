import 'dart:async';

import 'package:flutter/material.dart';

import '../data/repository.dart';
import '../models/dish.dart';
import '../state/app_state.dart';

class DishDetailScreen extends StatelessWidget {
  const DishDetailScreen({
    super.key,
    required this.dish,
    required this.regionName,
    required this.state,
    required this.repository,
  });

  final Dish dish;
  final String regionName;
  final AppState state;
  final RasoraRepository repository;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: state,
      builder: (context, _) => _buildContent(context),
    );
  }

  Widget _buildContent(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final isFavourite = state.isFavourite(dish.id);

    return Scaffold(
      body: CustomScrollView(
        slivers: <Widget>[
          SliverAppBar(
            expandedHeight: 180,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: <Color>[
                      dish.accent.withValues(alpha: 0.45),
                      scheme.primaryContainer,
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                alignment: Alignment.center,
                child: ExcludeSemantics(
                  child: Text(
                    dish.name.substring(0, 1),
                    style: Theme.of(context).textTheme.displayLarge?.copyWith(
                      color: dish.accent,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 40),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    dish.name,
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${dish.transliteration}  •  $regionName',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: <Widget>[
                      _InfoChip(
                        icon: dish.isVegetarian
                            ? Icons.eco_outlined
                            : Icons.restaurant_outlined,
                        label: dish.isVegetarian
                            ? 'Vegetarian'
                            : 'Non-vegetarian',
                      ),
                      _InfoChip(
                        icon: Icons.schedule_outlined,
                        label: '${dish.prepMinutes} min',
                      ),
                      Semantics(
                        label: 'Spice level ${dish.spiceLevel} of 3',
                        child: _InfoChip(
                          icon: Icons.local_fire_department_outlined,
                          label: 'Spice ${dish.spiceLevel}/3',
                        ),
                      ),
                      _InfoChip(
                        icon: Icons.category_outlined,
                        label: dish.category,
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  FilledButton.icon(
                    onPressed: () =>
                        unawaited(state.toggleFavourite(dish.id)),
                    icon: Icon(
                      isFavourite ? Icons.favorite : Icons.favorite_border,
                    ),
                    label: Text(
                      isFavourite ? 'Saved to favourites' : 'Save to favourites',
                    ),
                  ),
                  const SizedBox(height: 28),
                  _SectionTitle(title: 'The story'),
                  const SizedBox(height: 8),
                  Text(dish.story, style: Theme.of(context).textTheme.bodyLarge),
                  const SizedBox(height: 24),
                  _SectionTitle(title: 'Traditionally served'),
                  const SizedBox(height: 6),
                  Text(
                    dish.occasion,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 28),
                  _SectionTitle(title: 'Ingredients'),
                  const SizedBox(height: 8),
                  for (final ingredient in dish.ingredients)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Icon(
                            Icons.circle,
                            size: 8,
                            color: dish.accent,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              ingredient,
                              style: Theme.of(context).textTheme.bodyMedium,
                            ),
                          ),
                        ],
                      ),
                    ),
                  const SizedBox(height: 28),
                  _SectionTitle(title: 'Method'),
                  const SizedBox(height: 8),
                  for (var i = 0; i < dish.steps.length; i++)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          CircleAvatar(
                            radius: 14,
                            backgroundColor: dish.accent.withValues(alpha: 0.16),
                            child: Text(
                              '${i + 1}',
                              style: TextStyle(
                                color: dish.accent,
                                fontWeight: FontWeight.bold,
                                fontSize: 12,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.only(top: 2),
                              child: Text(
                                dish.steps[i],
                                style: Theme.of(context).textTheme.bodyMedium,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    children: <Widget>[
                      for (final tag in dish.tags) _TagPill(tag: tag),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.of(context).maybePop(),
        tooltip: 'Back',
        child: const Icon(Icons.arrow_back),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Text(
      title.toUpperCase(),
      style: Theme.of(context).textTheme.labelLarge?.copyWith(
        fontWeight: FontWeight.bold,
        letterSpacing: 1.2,
        color: Theme.of(context).colorScheme.primary,
      ),
    );
  }
}

class _InfoChip extends StatelessWidget {
  const _InfoChip({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHighest.withValues(alpha: 0.6),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Icon(icon, size: 16, color: scheme.primary),
          const SizedBox(width: 6),
          Text(label, style: Theme.of(context).textTheme.labelMedium),
        ],
      ),
    );
  }
}

class _TagPill extends StatelessWidget {
  const _TagPill({required this.tag});

  final String tag;

  @override
  Widget build(BuildContext context) {
    return Chip(label: Text(tag));
  }
}
