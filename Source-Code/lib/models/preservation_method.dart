import 'package:flutter/material.dart';

class PreservationMethod {
  const PreservationMethod({
    required this.id,
    required this.name,
    required this.principle,
    required this.keepsFor,
    required this.story,
    required this.exampleDishIds,
    required this.icon,
  });

  final String id;
  final String name;
  final String principle;
  final String keepsFor;
  final String story;
  final List<String> exampleDishIds;
  final IconData icon;
}
