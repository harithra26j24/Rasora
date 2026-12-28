import 'package:flutter/material.dart';

import '../data/repository.dart';
import '../models/dish.dart';
import '../state/app_state.dart';

class DishDetailScreen extends StatelessWidget {
  const DishDetailScreen({
    super.key,
    required this.dish,
    required this.regionName,
    required this.state,
    required this.repository,
  });

  final Dish dish;
  final String regionName;
  final AppState state;
  final RasoraRepository repository;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(dish.name)),
      body: Center(child: Text('${dish.name} - $regionName')),
    );
  }
}
