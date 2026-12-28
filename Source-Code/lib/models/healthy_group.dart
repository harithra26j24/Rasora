import 'package:flutter/material.dart';

class HealthyGroup {
  const HealthyGroup({
    required this.id,
    required this.title,
    required this.summary,
    required this.why,
    required this.exampleDishIds,
    required this.icon,
  });

  final String id;
  final String title;
  final String summary;
  final String why;
  final List<String> exampleDishIds;
  final IconData icon;
}
