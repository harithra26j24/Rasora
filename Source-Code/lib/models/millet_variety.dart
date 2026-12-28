import 'package:flutter/material.dart';

class MilletVariety {
  const MilletVariety({
    required this.id,
    required this.name,
    required this.localNames,
    required this.regions,
    required this.character,
    required this.story,
    required this.exampleDishIds,
    required this.icon,
  });

  final String id;
  final String name;
  final String localNames;
  final String regions;
  final String character;
  final String story;
  final List<String> exampleDishIds;
  final IconData icon;
}
