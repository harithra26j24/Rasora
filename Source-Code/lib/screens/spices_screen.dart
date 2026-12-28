import 'package:flutter/material.dart';

import '../data/repository.dart';
import '../data/spices.dart';
import '../models/dish.dart';
import '../models/spice.dart';
import '../state/app_state.dart';
import 'dish_detail_screen.dart';

class SpicesScreen extends StatelessWidget {
  const SpicesScreen({
    super.key,
    required this.state,
    required this.repository,
  });

  final AppState state;
  final RasoraRepository repository;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Traditional spices')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
        children: <Widget>[
          Text(
            'Traditional spices',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'The aromas, origins and kitchen roles behind India’s spice rack.',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 18),
          for (final spice in kSpices) ...<Widget>[
            _SpiceCard(
              spice: spice,
              dishes: _resolveDishes(repository, spice.exampleDishIds),
              onOpenDish: (dish) => Navigator.of(context).push<void>(
                MaterialPageRoute<void>(
                  builder: (_) => DishDetailScreen(
                    dish: dish,
                    regionName:
                        repository.regionById(dish.regionId)?.name ?? 'India',
                    state: state,
                    repository: repository,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
          ],
        ],
      ),
    );
  }

  static List<Dish> _resolveDishes(
    RasoraRepository repository,
    List<String> ids,
  ) {
    final result = <Dish>[];
    for (final id in ids) {
      final dish = repository.dishById(id);
      if (dish != null) result.add(dish);
    }
    return result;
  }
}

class _SpiceCard extends StatelessWidget {
  const _SpiceCard({
    required this.spice,
    required this.dishes,
    required this.onOpenDish,
  });

  final Spice spice;
  final List<Dish> dishes;
  final ValueChanged<Dish> onOpenDish;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Row(
              children: <Widget>[
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: spice.accent.withValues(alpha: 0.16),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  alignment: Alignment.center,
                  child: ExcludeSemantics(
                    child: Text(
                      spice.name.substring(0, 1),
                      style: TextStyle(
                        color: spice.accent,
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        spice.name,
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        spice.localName,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: spice.accent,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              spice.origin.toUpperCase(),
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: scheme.primary,
                fontWeight: FontWeight.bold,
                letterSpacing: 0.8,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              'Flavour: ${spice.flavour}',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            Text(spice.role, style: Theme.of(context).textTheme.bodyMedium),
            if (dishes.isNotEmpty) ...<Widget>[
              const SizedBox(height: 12),
              Text(
                'DISHES USING THIS SPICE',
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: scheme.onSurfaceVariant,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 0.8,
                ),
              ),
              const SizedBox(height: 6),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: <Widget>[
                  for (final dish in dishes)
                    ActionChip(
                      label: Text(dish.name),
                      onPressed: () => onOpenDish(dish),
                    ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}
