import 'package:flutter/material.dart';

import '../data/regional_varieties.dart';
import '../data/repository.dart';
import '../models/dish.dart';
import '../models/regional_variety.dart';
import '../state/app_state.dart';
import 'dish_detail_screen.dart';
import 'region_detail_screen.dart';

class RegionalVarietiesScreen extends StatelessWidget {
  const RegionalVarietiesScreen({
    super.key,
    required this.state,
    required this.repository,
  });

  final AppState state;
  final RasoraRepository repository;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Regional food varieties')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
        children: <Widget>[
          Text(
            'Regional food varieties',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Staple grains, cooking fats and signature spices — how India’s seven food regions differ at a glance.',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 18),
          for (final variety in kRegionalVarieties) ...<Widget>[
            _VarietyCard(
              variety: variety,
              dishes: _resolveDishes(repository, variety.exampleDishIds),
              onOpenRegion: () => Navigator.of(context).push<void>(
                MaterialPageRoute<void>(
                  builder: (_) => RegionDetailScreen(
                    region: repository.regionById(variety.regionId)!,
                    state: state,
                    repository: repository,
                  ),
                ),
              ),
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

class _VarietyCard extends StatelessWidget {
  const _VarietyCard({
    required this.variety,
    required this.dishes,
    required this.onOpenRegion,
    required this.onOpenDish,
  });

  final RegionalVariety variety;
  final List<Dish> dishes;
  final VoidCallback onOpenRegion;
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
                  child: Icon(variety.icon, color: scheme.primary),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    variety.title,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                TextButton(
                  onPressed: onOpenRegion,
                  child: const Text('Region'),
                ),
              ],
            ),
            const SizedBox(height: 10),
            _FactRow(label: 'Staple', value: variety.staple),
            const SizedBox(height: 4),
            _FactRow(label: 'Fat', value: variety.fat),
            const SizedBox(height: 4),
            _FactRow(label: 'Signature', value: variety.signature),
            const SizedBox(height: 10),
            Text(variety.note, style: Theme.of(context).textTheme.bodyMedium),
            if (dishes.isNotEmpty) ...<Widget>[
              const SizedBox(height: 12),
              Text(
                'TRY THESE DISHES',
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

class _FactRow extends StatelessWidget {
  const _FactRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: TextSpan(
        style: Theme.of(context).textTheme.bodyMedium,
        children: <TextSpan>[
          TextSpan(
            text: '$label: ',
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          TextSpan(text: value),
        ],
      ),
    );
  }
}
