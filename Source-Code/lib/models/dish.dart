import 'package:flutter/material.dart';

class Dish {
  const Dish({
    required this.id,
    required this.name,
    required this.transliteration,
    required this.regionId,
    required this.category,
    required this.summary,
    required this.story,
    required this.ingredients,
    required this.steps,
    required this.prepMinutes,
    required this.spiceLevel,
    required this.isVegetarian,
    required this.occasion,
    required this.tags,
    required this.accentHex,
  });

  final String id;
  final String name;
  final String transliteration;
  final String regionId;
  final String category;
  final String summary;
  final String story;
  final List<String> ingredients;
  final List<String> steps;
  final int prepMinutes;
  final int spiceLevel;
  final bool isVegetarian;
  final String occasion;
  final List<String> tags;
  final int accentHex;

  Color get accent => Color(accentHex);
}
