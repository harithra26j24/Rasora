import 'package:flutter/material.dart';

class VillageTradition {
  const VillageTradition({
    required this.id,
    required this.title,
    required this.summary,
    required this.details,
    required this.exampleDishIds,
    required this.icon,
  });

  final String id;
  final String title;
  final String summary;
  final String details;
  final List<String> exampleDishIds;
  final IconData icon;
}
