import 'package:flutter/material.dart';

class FoodHabit {
  const FoodHabit({
    required this.id,
    required this.title,
    required this.root,
    required this.practice,
    required this.whyItEndured,
    required this.exampleDishIds,
    required this.icon,
  });

  final String id;
  final String title;
  final String root;
  final String practice;
  final String whyItEndured;
  final List<String> exampleDishIds;
  final IconData icon;
}
