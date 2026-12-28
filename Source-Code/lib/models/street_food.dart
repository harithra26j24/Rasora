import 'package:flutter/material.dart';

class StreetFoodSpot {
  const StreetFoodSpot({
    required this.id,
    required this.title,
    required this.cities,
    required this.signature,
    required this.story,
    required this.exampleDishIds,
    required this.icon,
  });

  final String id;
  final String title;
  final String cities;
  final String signature;
  final String story;
  final List<String> exampleDishIds;
  final IconData icon;
}
