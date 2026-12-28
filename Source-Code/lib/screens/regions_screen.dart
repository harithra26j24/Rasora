import 'package:flutter/material.dart';

import '../data/repository.dart';
import '../models/region.dart';
import '../state/app_state.dart';
import 'region_detail_screen.dart';

class RegionsScreen extends StatelessWidget {
  const RegionsScreen({
    super.key,
    required this.state,
    required this.repository,
  });

  final AppState state;
  final RasoraRepository repository;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = constraints.maxWidth >= 820 ? 2 : 1;
        return SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                'India by region',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                'Staples, climate and tradition shape every regional table.',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 18),
              Wrap(
                spacing: 12,
                runSpacing: 12,
                children: <Widget>[
                  for (final region in repository.regions)
                    SizedBox(
                      width: (constraints.maxWidth - 32 - 12 * (columns - 1)) /
                          columns,
                      child: _RegionCard(
                        region: region,
                        dishCount:
                            repository.dishesForRegion(region.id).length,
                        onOpen: () => Navigator.of(context).push<void>(
                          MaterialPageRoute<void>(
                            builder: (_) => RegionDetailScreen(
                              region: region,
                              state: state,
                              repository: repository,
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}

class _RegionCard extends StatelessWidget {
  const _RegionCard({
    required this.region,
    required this.dishCount,
    required this.onOpen,
  });

  final Region region;
  final int dishCount;
  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Card(
      child: InkWell(
        onTap: onOpen,
        borderRadius: BorderRadius.circular(20),
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Row(
                children: <Widget>[
                  Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      color: region.accent.withValues(alpha: 0.16),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    alignment: Alignment.center,
                    child: Icon(Icons.map_outlined, color: region.accent),
                  ),
                  const Spacer(),
                  Text(
                    '$dishCount dishes',
                    style: Theme.of(context).textTheme.labelMedium?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                region.name,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                region.states,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: region.accent,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                region.intro,
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: <Widget>[
                  for (final staple in region.staples)
                    Chip(
                      label: Text(staple),
                      visualDensity: VisualDensity.compact,
                      labelStyle: Theme.of(context).textTheme.labelSmall,
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
