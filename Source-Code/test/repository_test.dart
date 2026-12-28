import 'package:flutter_test/flutter_test.dart';
import 'package:rasora/data/festivals.dart';
import 'package:rasora/data/food_habits.dart';
import 'package:rasora/data/healthy.dart';
import 'package:rasora/data/methods.dart';
import 'package:rasora/data/millets.dart';
import 'package:rasora/data/preservation.dart';
import 'package:rasora/data/regional_varieties.dart';
import 'package:rasora/data/repository.dart';
import 'package:rasora/data/spices.dart';
import 'package:rasora/data/street_foods.dart';
import 'package:rasora/data/sweets.dart';
import 'package:rasora/data/village.dart';

void main() {
  const repository = RasoraRepository();

  test('catalogue has unique ids and valid region references', () {
    final dishes = repository.dishes;
    expect(dishes.length, greaterThan(30));
    expect(
      dishes.map((dish) => dish.id).toSet().length,
      dishes.length,
    );
    for (final dish in dishes) {
      expect(repository.regionById(dish.regionId), isNotNull);
      expect(dish.ingredients, isNotEmpty);
      expect(dish.steps, isNotEmpty);
    }
  });

  test('search supports keywords, region and state filters', () {
    expect(repository.search('chettinad').length, greaterThan(0));
    expect(
      repository.search('', regionId: 'north').every(
        (dish) => dish.regionId == 'north',
      ),
      isTrue,
    );
    final tamilNadu = repository.search('', stateFilter: 'Tamil Nadu');
    expect(tamilNadu.length, repository.dishesForState('Tamil Nadu').length);
    expect(tamilNadu.every((dish) => dish.tags.contains('Tamil Nadu')), isTrue);
  });

  test('dish of the day is deterministic', () {
    final date = DateTime(2026, 12, 28);
    expect(repository.dishOfTheDay(date).id, repository.dishOfTheDay(date).id);
  });

  test('every cooking method references real dishes', () {
    for (final method in kMethods) {
      expect(method.exampleDishIds, isNotEmpty);
      for (final id in method.exampleDishIds) {
        expect(repository.dishById(id), isNotNull, reason: id);
      }
    }
  });

  test('every village tradition references real dishes', () {
    for (final tradition in kVillageTraditions) {
      expect(tradition.exampleDishIds, isNotEmpty);
      for (final id in tradition.exampleDishIds) {
        expect(repository.dishById(id), isNotNull, reason: id);
      }
    }
  });

  test('every spice references real dishes', () {
    for (final spice in kSpices) {
      expect(spice.exampleDishIds, isNotEmpty);
      for (final id in spice.exampleDishIds) {
        expect(repository.dishById(id), isNotNull, reason: id);
      }
    }
  });

  test('every healthy food group references real dishes', () {
    for (final group in kHealthyGroups) {
      expect(group.exampleDishIds, isNotEmpty);
      for (final id in group.exampleDishIds) {
        expect(repository.dishById(id), isNotNull, reason: id);
      }
    }
  });

  test('every festival references real dishes', () {
    for (final festival in kFestivals) {
      expect(festival.exampleDishIds, isNotEmpty);
      for (final id in festival.exampleDishIds) {
        expect(repository.dishById(id), isNotNull, reason: id);
      }
    }
  });

  test('every sweet tradition references real dishes', () {
    for (final tradition in kSweetTraditions) {
      expect(tradition.exampleDishIds, isNotEmpty);
      for (final id in tradition.exampleDishIds) {
        expect(repository.dishById(id), isNotNull, reason: id);
      }
    }
  });

  test('every regional variety references a real region and real dishes', () {
    for (final variety in kRegionalVarieties) {
      expect(repository.regionById(variety.regionId), isNotNull, reason: variety.regionId);
      expect(variety.exampleDishIds, isNotEmpty);
      for (final id in variety.exampleDishIds) {
        expect(repository.dishById(id), isNotNull, reason: id);
        expect(repository.dishById(id)!.regionId, variety.regionId, reason: id);
      }
    }
  });

  test('every millet variety references real dishes', () {
    for (final variety in kMilletVarieties) {
      expect(variety.exampleDishIds, isNotEmpty);
      for (final id in variety.exampleDishIds) {
        expect(repository.dishById(id), isNotNull, reason: id);
      }
    }
  });

  test('every ancient food habit references real dishes', () {
    for (final habit in kFoodHabits) {
      expect(habit.exampleDishIds, isNotEmpty);
      for (final id in habit.exampleDishIds) {
        expect(repository.dishById(id), isNotNull, reason: id);
      }
    }
  });

  test('every street food spot references real dishes', () {
    for (final spot in kStreetFoodSpots) {
      expect(spot.exampleDishIds, isNotEmpty);
      for (final id in spot.exampleDishIds) {
        expect(repository.dishById(id), isNotNull, reason: id);
      }
    }
  });

  test('every preservation method references real dishes', () {
    for (final method in kPreservationMethods) {
      expect(method.exampleDishIds, isNotEmpty);
      for (final id in method.exampleDishIds) {
        expect(repository.dishById(id), isNotNull, reason: id);
      }
    }
  });
}
