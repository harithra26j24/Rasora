import 'package:flutter/material.dart';

class RegionalVariety {
  const RegionalVariety({
    required this.regionId,
    required this.title,
    required this.staple,
    required this.fat,
    required this.signature,
    required this.note,
    required this.exampleDishIds,
    required this.icon,
  });

  final String regionId;
  final String title;
  final String staple;
  final String fat;
  final String signature;
  final String note;
  final List<String> exampleDishIds;
  final IconData icon;
}
