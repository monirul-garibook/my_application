import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/demo_task.dart';

class DemoTaskNotifier extends Notifier<List<DemoTask>> {
  @override
  List<DemoTask> build() {
    final now = DateTime.now();
    return [
      DemoTask(
        id: '1',
        title: 'Explore Riverpod 3 Notifier',
        description: 'Review how NotifierProvider manages immutable state.',
        priority: TaskPriority.high,
        createdAt: now.subtract(const Duration(hours: 3)),
      ),
      DemoTask(
        id: '2',
        title: 'Build Demo UI Components',
        description: 'Create clean Material 3 task cards and filter chips.',
        priority: TaskPriority.medium,
        isCompleted: true,
        createdAt: now.subtract(const Duration(hours: 2)),
      ),
      DemoTask(
        id: '3',
        title: 'Write Widget Tests',
        description: 'Verify task creation, toggling, and filtering behavior.',
        priority: TaskPriority.low,
        createdAt: now.subtract(const Duration(hours: 1)),
      ),
    ];
  }

  void addTask({
    required String title,
    String description = '',
    TaskPriority priority = TaskPriority.medium,
  }) {
    final trimmed = title.trim();
    if (trimmed.isEmpty) return;

    final newTask = DemoTask(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      title: trimmed,
      description: description.trim(),
      priority: priority,
      createdAt: DateTime.now(),
    );

    state = [newTask, ...state];
  }

  void toggleTask(String id) {
    state = [
      for (final task in state)
        if (task.id == id)
          task.copyWith(isCompleted: !task.isCompleted)
        else
          task,
    ];
  }

  void deleteTask(String id) {
    state = state.where((task) => task.id != id).toList();
  }

  void clearCompleted() {
    state = state.where((task) => !task.isCompleted).toList();
  }
}

class TaskFilterNotifier extends Notifier<TaskFilter> {
  @override
  TaskFilter build() => TaskFilter.all;

  void setFilter(TaskFilter filter) {
    state = filter;
  }
}

final demoTaskListProvider =
    NotifierProvider<DemoTaskNotifier, List<DemoTask>>(DemoTaskNotifier.new);

final taskFilterProvider =
    NotifierProvider<TaskFilterNotifier, TaskFilter>(TaskFilterNotifier.new);

final filteredTasksProvider = Provider<List<DemoTask>>((ref) {
  final tasks = ref.watch(demoTaskListProvider);
  final filter = ref.watch(taskFilterProvider);

  return switch (filter) {
    TaskFilter.all => tasks,
    TaskFilter.pending => tasks.where((t) => !t.isCompleted).toList(),
    TaskFilter.completed => tasks.where((t) => t.isCompleted).toList(),
  };
});

final taskStatsProvider = Provider<({int total, int completed, int pending})>((
  ref,
) {
  final tasks = ref.watch(demoTaskListProvider);
  final completed = tasks.where((t) => t.isCompleted).length;
  return (
    total: tasks.length,
    completed: completed,
    pending: tasks.length - completed,
  );
});
