import '../models/task.dart';
import '../repositories/task_repository.dart';

/// Holds the business rules for working with tasks: validating input and
/// marking tasks complete. It depends on [TaskRepository] for storage,
/// and that dependency is injected through Riverpod rather than created
/// here directly.
class TaskService {
  final TaskRepository _repository;

  TaskService(this._repository);

  /// Adds a new task. Returns an error message, or null on success.
  String? addTask(String title) {
    if (title.trim().isEmpty) return 'Task title cannot be empty.';
    _repository.add(title.trim());
    return null;
  }

  List<Task> listTasks() => _repository.getAll();

  /// Marks a task complete. Returns an error message, or null on success.
  String? completeTask(int id) {
    final task = _repository.getById(id);
    if (task == null) return 'No task found with ID $id.';
    task.isDone = true;
    return null;
  }
}
