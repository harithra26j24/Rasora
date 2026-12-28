import 'package:flutter/material.dart';

class Region {
  const Region({
    required this.id,
    required this.name,
    required this.states,
    required this.intro,
    required this.staples,
    required this.accentHex,
  });

  final String id;
  final String name;
  final String states;
  final String intro;
  final List<String> staples;
  final int accentHex;

  Color get accent => Color(accentHex);
}
