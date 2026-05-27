import 'package:flutter/foundation.dart';
import '../models/goal.dart';

class GoalsProvider extends ChangeNotifier {
  final List<Goal> _goals = [
    Goal(
      id: '1',
      title: 'Read 10 pages of a book',
      dueDate: DateTime.now().add(const Duration(days: 1)),
      lastTouched: DateTime.now().subtract(const Duration(days: 3)),
    ),
    Goal(
      id: '2',
      title: 'Go for a 20-minute walk',
      dueDate: DateTime.now().add(const Duration(days: 2)),
      lastTouched: DateTime.now().subtract(const Duration(days: 1)),
    ),
    Goal(
      id: '3',
      title: 'Reply to emails',
      dueDate: DateTime.now(),
      lastTouched: DateTime.now().subtract(const Duration(days: 5)),
    ),
    Goal(
      id: '4',
      title: 'Draft weekly report outline',
      dueDate: DateTime.now().add(const Duration(days: 3)),
      lastTouched: DateTime.now().subtract(const Duration(days: 2)),
    ),
    Goal(
      id: '5',
      title: 'Clean workspace',
      isDone: true,
      lastTouched: DateTime.now(),
    ),
    Goal(
      id: '6',
      title: 'Call mom 📞',
      isDone: true,
      lastTouched: DateTime.now(),
    ),
  ];

  List<Goal> get upcomingGoals =>
      _goals.where((g) => !g.isDone).toList();

  List<Goal> get doneGoals =>
      _goals.where((g) => g.isDone).toList();

  List<Goal> get skippedGoals =>
      _goals.where((g) => !g.isDone).toList();

  Goal? get mostNeglectedGoal {
    if (_goals.isEmpty) return null;
    final open = _goals.where((g) => !g.isDone).toList();
    if (open.isEmpty) return null;
    open.sort((a, b) => b.daysSinceLastTouched.compareTo(a.daysSinceLastTouched));
    return open.first;
  }

  void addGoal(String title, DateTime? dueDate) {
    _goals.add(Goal(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title,
      dueDate: dueDate,
    ));
    notifyListeners();
  }

  void toggleDone(String id) {
    final goal = _goals.firstWhere((g) => g.id == id);
    goal.isDone = !goal.isDone;
    goal.lastTouched = DateTime.now();
    notifyListeners();
  }

  void markSkipped(String id) {
    final goal = _goals.firstWhere((g) => g.id == id);
    goal.isSkipped = true;
    notifyListeners();
  }
}
