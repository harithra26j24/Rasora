import 'package:flutter/material.dart';

class Spice {
  const Spice({
    required this.id,
    required this.name,
    required this.localName,
    required this.origin,
    required this.flavour,
    required this.role,
    required this.exampleDishIds,
    required this.accentHex,
  });

  final String id;
  final String name;
  final String localName;
  final String origin;
  final String flavour;
  final String role;
  final List<String> exampleDishIds;
  final int accentHex;

  Color get accent => Color(accentHex);
}
