import '../models/task.dart';

/// Stores tasks in memory. This is the only place that touches the
/// underlying storage; the service layer never manages a list directly.
class TaskRepository {
  final List<Task> _tasks = [];
  int _nextId = 1;

  List<Task> getAll() => List.unmodifiable(_tasks);

  Task add(String title) {
    final task = Task(id: _nextId++, title: title);
    _tasks.add(task);
    return task;
  }

  Task? getById(int id) {
    for (final task in _tasks) {
      if (task.id == id) return task;
    }
    return null;
  }
}
