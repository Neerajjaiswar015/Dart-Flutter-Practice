// Capstone — Task Manager: CRUD, filter by status, empty states, and a
// confirmation dialog before destructive delete (Day 7 polish).

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/task.dart';
import '../providers/task_provider.dart';
import 'add_edit_task_screen.dart';

class TaskManagerScreen extends StatelessWidget {
  const TaskManagerScreen({super.key});

  Future<void> _openAddTask(BuildContext context) async {
    final provider = context.read<TaskProvider>();
    final title = await Navigator.push<String>(
      context,
      MaterialPageRoute(builder: (_) => const AddEditTaskScreen()),
    );
    if (title != null && title.isNotEmpty) {
      provider.addTask(title);
    }
  }

  Future<void> _openEditTask(BuildContext context, Task task) async {
    final provider = context.read<TaskProvider>();
    final title = await Navigator.push<String>(
      context,
      MaterialPageRoute(builder: (_) => AddEditTaskScreen(task: task)),
    );
    if (title != null && title.isNotEmpty) {
      provider.editTask(task.id, title);
    }
  }

  Future<void> _confirmDelete(BuildContext context, Task task) async {
    final provider = context.read<TaskProvider>();
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Delete task?'),
        content: Text('Delete "${task.title}"? This cannot be undone.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      provider.deleteTask(task.id);
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<TaskProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('Task Manager')),
      body: provider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: SegmentedButton<TaskFilter>(
                    segments: const [
                      ButtonSegment(value: TaskFilter.all, label: Text('All')),
                      ButtonSegment(
                        value: TaskFilter.active,
                        label: Text('Active'),
                      ),
                      ButtonSegment(
                        value: TaskFilter.completed,
                        label: Text('Completed'),
                      ),
                    ],
                    selected: {provider.filter},
                    onSelectionChanged: (selection) =>
                        provider.setFilter(selection.first),
                  ),
                ),
                Expanded(
                  child: provider.tasks.isEmpty
                      ? _EmptyState(filter: provider.filter)
                      : ListView.builder(
                          itemCount: provider.tasks.length,
                          itemBuilder: (context, index) {
                            final task = provider.tasks[index];
                            return Card(
                              margin: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 6,
                              ),
                              child: ListTile(
                                leading: Checkbox(
                                  value: task.isCompleted,
                                  onChanged: (_) =>
                                      provider.toggleComplete(task.id),
                                ),
                                title: Text(
                                  task.title,
                                  style: task.isCompleted
                                      ? const TextStyle(
                                          decoration:
                                              TextDecoration.lineThrough,
                                          color: Colors.grey,
                                        )
                                      : null,
                                ),
                                trailing: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    IconButton(
                                      icon: const Icon(Icons.edit_outlined),
                                      tooltip: 'Edit',
                                      onPressed: () =>
                                          _openEditTask(context, task),
                                    ),
                                    IconButton(
                                      icon: const Icon(Icons.delete_outline),
                                      tooltip: 'Delete',
                                      onPressed: () =>
                                          _confirmDelete(context, task),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                ),
              ],
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _openAddTask(context),
        tooltip: 'Add task',
        child: const Icon(Icons.add),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  final TaskFilter filter;

  const _EmptyState({required this.filter});

  @override
  Widget build(BuildContext context) {
    final message = switch (filter) {
      TaskFilter.all => 'No tasks yet. Tap + to add one.',
      TaskFilter.active => 'No active tasks.',
      TaskFilter.completed => 'No completed tasks yet.',
    };
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.checklist, size: 64, color: Colors.grey[400]),
            const SizedBox(height: 16),
            Text(
              message,
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey[600]),
            ),
          ],
        ),
      ),
    );
  }
}
