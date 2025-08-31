import 'package:shared_preferences/shared_preferences.dart';

class PlanRepository {
  static const _storageKey = 'weekly_plan_v1';

  final List<String> _plan = [];

  List<String> get plan => List.unmodifiable(_plan);
  bool get isEmpty => _plan.isEmpty;

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getStringList(_storageKey) ?? [];
    _plan
      ..clear()
      ..addAll(saved);
  }

  Future<void> _save() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_storageKey, _plan);
  }

  Future<void> set(List<String> items) async {
    _plan
      ..clear()
      ..addAll(items);
    await _save();
  }

  Future<void> clear() async {
    _plan.clear();
    await _save();
  }
}
