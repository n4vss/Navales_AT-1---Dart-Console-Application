import 'package:riverpod/riverpod.dart';

import '../repositories/task_repository.dart';
import '../services/task_service.dart';

/// Dependency injection wiring. Instead of the UI writing
/// `TaskService(TaskRepository())` by hand, each piece is declared as a
/// Riverpod [Provider]. `taskServiceProvider` watches
/// `taskRepositoryProvider` and Riverpod takes care of building both and
/// injecting the repository into the service automatically.

final taskRepositoryProvider = Provider<TaskRepository>((ref) {
  return TaskRepository();
});

final taskServiceProvider = Provider<TaskService>((ref) {
  final repository = ref.watch(taskRepositoryProvider);
  return TaskService(repository);
});
