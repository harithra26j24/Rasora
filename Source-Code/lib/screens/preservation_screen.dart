import 'package:flutter/material.dart';

import '../data/preservation.dart';
import '../data/repository.dart';
import '../models/dish.dart';
import '../models/preservation_method.dart';
import '../state/app_state.dart';
import 'dish_detail_screen.dart';

class PreservationScreen extends StatelessWidget {
  const PreservationScreen({
    super.key,
    required this.state,
    required this.repository,
  });

  final AppState state;
  final RasoraRepository repository;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Food preservation methods')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
        children: <Widget>[
          Text(
            'Food preservation methods',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'How Indian kitchens kept harvests through lean seasons: sun-drying, pickling, fermentation, smoking, reduction and syrup.',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 18),
          for (final method in kPreservationMethods) ...<Widget>[
            _PreservationCard(
              method: method,
              dishes: _resolveDishes(repository, method.exampleDishIds),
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

class _PreservationCard extends StatelessWidget {
  const _PreservationCard({
    required this.method,
    required this.dishes,
    required this.onOpenDish,
  });

  final PreservationMethod method;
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
                    color: scheme.primaryContainer,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  alignment: Alignment.center,
                  child: Icon(method.icon, color: scheme.primary),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    method.name,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              method.principle,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'KEEPS: ${method.keepsFor.toUpperCase()}',
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: scheme.primary,
                fontWeight: FontWeight.bold,
                letterSpacing: 0.8,
              ),
            ),
            const SizedBox(height: 8),
            Text(method.story, style: Theme.of(context).textTheme.bodyMedium),
            if (dishes.isNotEmpty) ...<Widget>[
              const SizedBox(height: 12),
              Text(
                'PRESERVED EXAMPLES',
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
