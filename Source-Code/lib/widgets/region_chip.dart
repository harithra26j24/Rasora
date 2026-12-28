import 'package:flutter/material.dart';

class RegionChip extends StatelessWidget {
  const RegionChip({
    super.key,
    required this.label,
    required this.selected,
    required this.accent,
    required this.onSelected,
  });

  final String label;
  final bool selected;
  final Color accent;
  final VoidCallback onSelected;

  @override
  Widget build(BuildContext context) {
    return ChoiceChip(
      label: Text(label),
      selected: selected,
      onSelected: (_) => onSelected(),
      selectedColor: accent.withValues(alpha: 0.2),
      side: BorderSide(
        color: selected ? accent : Theme.of(context).colorScheme.outlineVariant,
      ),
      labelStyle: TextStyle(
        fontWeight: selected ? FontWeight.bold : FontWeight.w500,
        color: selected ? accent : null,
      ),
    );
  }
}
