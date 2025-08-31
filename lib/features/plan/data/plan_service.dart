// lib/features/plan/data/plan_service.dart
class PlanService {
  List<String> generate(List<String> meals, int count) {
    if (meals.length < count) {
      throw ArgumentError(
          'Not enough meals: need $count, have ${meals.length}');
    }
    final shuffled = List.of(meals)..shuffle();
    return shuffled.take(count).toList();
  }
}
