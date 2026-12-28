import 'package:flutter/material.dart';

class CookingMethod {
  const CookingMethod({
    required this.id,
    required this.name,
    required this.origin,
    required this.summary,
    required this.howItWorks,
    required this.exampleDishIds,
    required this.icon,
  });

  final String id;
  final String name;
  final String origin;
  final String summary;
  final String howItWorks;
  final List<String> exampleDishIds;
  final IconData icon;
}
