import '../models/dish.dart';
import '../models/region.dart';
import 'dishes.dart';
import 'regions.dart';

class RasoraRepository {
  const RasoraRepository();

  List<Dish> get dishes => List<Dish>.unmodifiable(kDishes);
  List<Region> get regions => List<Region>.unmodifiable(kRegions);

  Dish? dishById(String id) {
    for (final dish in kDishes) {
      if (dish.id == id) return dish;
    }
    return null;
  }

  Region? regionById(String id) {
    for (final region in kRegions) {
      if (region.id == id) return region;
    }
    return null;
  }

  List<Dish> dishesForRegion(String regionId) => List<Dish>.unmodifiable(
    kDishes.where((dish) => dish.regionId == regionId),
  );

  Dish dishOfTheDay(DateTime date) => kDishes[date.day % kDishes.length];

  List<Dish> dishesForState(String stateName) => List<Dish>.unmodifiable(
    kDishes.where(
      (dish) => dish.tags.any(
        (tag) => tag.toLowerCase() == stateName.toLowerCase(),
      ),
    ),
  );

  List<Dish> search(String rawQuery, {String? regionId, String? stateFilter}) {
    final query = rawQuery.trim().toLowerCase();
    return List<Dish>.unmodifiable(
      kDishes.where((dish) {
        if (regionId != null && dish.regionId != regionId) return false;
        if (stateFilter != null &&
            !dish.tags.any(
              (tag) => tag.toLowerCase() == stateFilter.toLowerCase(),
            )) {
          return false;
        }
        if (query.isEmpty) return true;
        final haystack = <String>[
          dish.name,
          dish.transliteration,
          dish.category,
          dish.summary,
          dish.occasion,
          regionById(dish.regionId)?.name ?? '',
          ...dish.tags,
        ].join(' ').toLowerCase();
        return haystack.contains(query);
      }),
    );
  }
}
