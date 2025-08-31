import 'package:shared_preferences/shared_preferences.dart';

class MealsRepository {
  static const _storageKey = 'meals_v1';

  final List<String> _meals = [];

  List<String> get all => List.unmodifiable(_meals);
  int get count => _meals.length;
  bool get isEmpty => _meals.isEmpty;

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getStringList(_storageKey) ?? [];
    _meals
      ..clear()
      ..addAll(saved);
  }

  Future<void> _save() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_storageKey, _meals);
  }

  Future<void> add(String name) async {
    _meals.add(name);
    await _save();
  }

  Future<void> removeAt(int index) async {
    _meals.removeAt(index);
    await _save();
  }

  Future<void> updateAt(int index, String name) async {
    _meals[index] = name;
    await _save();
  }
}
