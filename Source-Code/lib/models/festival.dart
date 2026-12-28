import 'package:flutter/material.dart';

class Festival {
  const Festival({
    required this.id,
    required this.name,
    required this.when,
    required this.summary,
    required this.traditions,
    required this.exampleDishIds,
    required this.icon,
  });

  final String id;
  final String name;
  final String when;
  final String summary;
  final String traditions;
  final List<String> exampleDishIds;
  final IconData icon;
}
