import 'package:flutter/material.dart';

class SweetTradition {
  const SweetTradition({
    required this.id,
    required this.title,
    required this.base,
    required this.technique,
    required this.story,
    required this.exampleDishIds,
    required this.icon,
  });

  final String id;
  final String title;
  final String base;
  final String technique;
  final String story;
  final List<String> exampleDishIds;
  final IconData icon;
}
