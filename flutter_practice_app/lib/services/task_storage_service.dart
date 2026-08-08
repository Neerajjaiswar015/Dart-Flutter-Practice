// Capstone — local persistence, same pattern as Day 5's ItemStorageService.

import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/task.dart';

class TaskStorageService {
  static const _key = 'tasks';

  Future<List<Task>> loadTasks() async {
    final prefs = await SharedPreferences.getInstance();
    final stored = prefs.getStringList(_key) ?? [];
    return stored.map((s) => Task.fromJson(jsonDecode(s))).toList();
  }

  Future<void> saveTasks(List<Task> tasks) async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = tasks.map((task) => jsonEncode(task.toJson())).toList();
    await prefs.setStringList(_key, encoded);
  }
}
