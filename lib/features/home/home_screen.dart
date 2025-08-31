import 'package:flutter/material.dart';
import '../meals/meals_screen.dart';
import '../meals/data/meals_repository.dart';
import '../plan/plan_screen.dart';
import '../plan/data/plan_service.dart';
import '../plan/data/plan_repository.dart';
import '../../common/dialogs.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int? _activeIndex;
  final MealsRepository _mealsRepo = MealsRepository();
  final PlanRepository _planRepo = PlanRepository();
  final PlanService _planService = PlanService();

  List<String> _weeklyPlan = [];
  int _currentTab = 0;

  void _clearPlan() {
    setState(() => _weeklyPlan = []);
    _planRepo.clear();
  }

  Future<void> _showAddMealDialog() async {
    final result = await promptAddMeal(context);
    if (result == null) return;
    final name = result.trim();
    if (name.isEmpty) return;
    _mealsRepo.add(name);
    if (!mounted) return;
    setState(() => _activeIndex = null);
  }

  Future<void> _removeMealAt(int index) async {
    _mealsRepo.removeAt(index);
    if (!mounted) return;
    setState(() {});
  }

  void _generatePlan(int count) {
    try {
      final plan = _planService.generate(_mealsRepo.all, count);
      setState(() => _weeklyPlan = plan);
      _planRepo.set(plan);
    } catch (_) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Please add at least $count meals')),
      );
    }
  }

  Future<void> _askCountAndGenerate() async {
    final total = _mealsRepo.count;
    if (total == 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Add meals first')),
      );
      return;
    }

    final max = total < 7 ? total : 7;
    final initial = max >= 5 ? 5 : max;

    final result = await promptCount(
      context,
      max: max,
      initial: initial,
    );
    if (result != null) _generatePlan(result);
  }

  Future<void> _editMealAt(int index) async {
    final oldName = _mealsRepo.all[index];
    final controller = TextEditingController(text: oldName);

    final result = await showDialog<String>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Edit meal'),
        content: TextField(
          controller: controller,
          autofocus: true,
          decoration: const InputDecoration(hintText: 'Meal name'),
          textInputAction: TextInputAction.done,
          onSubmitted: (v) => Navigator.pop(context, v),
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel')),
          FilledButton(
              onPressed: () => Navigator.pop(context, controller.text),
              child: const Text('Save')),
        ],
      ),
    );

    if (result == null) return;
    final newName = result.trim();
    if (newName.isEmpty) return;

    _mealsRepo.updateAt(index, newName);
    if (!mounted) return;
    setState(() => _activeIndex = null);
  }

  Widget _buildBody() {
    switch (_currentTab) {
      case 0:
        return MealsScreen(
          meals: _mealsRepo.all,
          onRemove: _removeMealAt,
          onEdit: _editMealAt,
          activeIndex: _activeIndex,
          onSetActive: (i) => setState(() => _activeIndex = i),
        );
      case 1:
        return PlanScreen(
          weeklyPlan: _weeklyPlan,
          onGenerate: _askCountAndGenerate,
          onClear: _clearPlan,
        );
      default:
        return const SizedBox.shrink();
    }
  }

  @override
  void initState() {
    super.initState();
    _init();
  }

  Future<void> _init() async {
    await _mealsRepo.load();
    await _planRepo.load();
    setState(() {
      _weeklyPlan = _planRepo.plan;
    });
  }

  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('FoodWeek')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: _buildBody(),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentTab,
        onTap: (i) => setState(() => _currentTab = i),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.list), label: 'Meals'),
          BottomNavigationBarItem(
              icon: Icon(Icons.calendar_view_week), label: 'Plan')
        ],
      ),
      floatingActionButton: _currentTab == 0
          ? FloatingActionButton.extended(
              onPressed: _showAddMealDialog,
              tooltip: 'Add meal',
              label: const Text('Add meal'),
            )
          : null,
    );
  }
}
