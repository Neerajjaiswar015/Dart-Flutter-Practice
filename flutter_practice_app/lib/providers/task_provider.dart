// Capstone — Provider (Day 4) + persistence (Day 5) + CRUD (Day 6) combined:
// TaskProvider is the single source of truth for tasks, filtering, and
// saving, so the UI screens stay thin.

import 'package:flutter/foundation.dart';
import '../models/task.dart';
import '../services/task_storage_service.dart';

enum TaskFilter { all, active, completed }

class TaskProvider extends ChangeNotifier {
  final TaskStorageService _storage = TaskStorageService();
  List<Task> _tasks = [];
  TaskFilter _filter = TaskFilter.all;
  bool isLoading = true;

  TaskProvider() {
    _loadTasks();
  }

  Future<void> _loadTasks() async {
    _tasks = await _storage.loadTasks();
    isLoading = false;
    notifyListeners();
  }

  TaskFilter get filter => _filter;

  List<Task> get tasks {
    switch (_filter) {
      case TaskFilter.active:
        return _tasks.where((t) => !t.isCompleted).toList();
      case TaskFilter.completed:
        return _tasks.where((t) => t.isCompleted).toList();
      case TaskFilter.all:
        return _tasks;
    }
  }

  void setFilter(TaskFilter filter) {
    _filter = filter;
    notifyListeners();
  }

  void addTask(String title) {
    _tasks.add(Task(id: DateTime.now().microsecondsSinceEpoch, title: title));
    _persist();
  }

  void editTask(int id, String newTitle) {
    final index = _tasks.indexWhere((t) => t.id == id);
    if (index == -1) return;
    _tasks[index] = _tasks[index].copyWith(title: newTitle);
    _persist();
  }

  void deleteTask(int id) {
    _tasks.removeWhere((t) => t.id == id);
    _persist();
  }

  void toggleComplete(int id) {
    final index = _tasks.indexWhere((t) => t.id == id);
    if (index == -1) return;
    _tasks[index] = _tasks[index].copyWith(
      isCompleted: !_tasks[index].isCompleted,
    );
    _persist();
  }

  void _persist() {
    notifyListeners();
    _storage.saveTasks(_tasks);
  }
}
