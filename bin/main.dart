import 'dart:io';

import 'package:riverpod/riverpod.dart';

import 'package:todo_console/providers/providers.dart';
import 'package:todo_console/services/task_service.dart';

/// Entry point. Riverpod's DI happens once here: we create a
/// ProviderContainer and read taskServiceProvider from it. Everything
/// after that only talks to TaskService, never to TaskRepository directly.
void main() {
  final container = ProviderContainer();
  final taskService = container.read(taskServiceProvider);

  print('=================================');
  print(' To-Do List (Dart + Riverpod)');
  print('=================================');

  var running = true;
  while (running) {
    printMenu();
    final choice = readLine('Choose an option: ');

    switch (choice) {
      case '1':
        addTask(taskService);
        break;
      case '2':
        listTasks(taskService);
        break;
      case '3':
        completeTask(taskService);
        break;
      case '0':
        running = false;
        print('Goodbye!');
        break;
      default:
        print('Invalid option. Please try again.\n');
    }
  }

  container.dispose();
}

void printMenu() {
  print('''
---------------------------------
1. Add a task
2. List all tasks
3. Mark a task as done
0. Exit
---------------------------------''');
}

void addTask(TaskService taskService) {
  final title = readLine('Task title: ');
  final error = taskService.addTask(title);
  if (error != null) {
    print('Could not add task: $error\n');
  } else {
    print('Task added.\n');
  }
}

void listTasks(TaskService taskService) {
  final tasks = taskService.listTasks();
  print('\n-- Tasks --');
  if (tasks.isEmpty) {
    print('No tasks yet.\n');
    return;
  }
  for (final task in tasks) {
    print(task);
  }
  print('');
}

void completeTask(TaskService taskService) {
  final idInput = readLine('Task ID to mark done: ');
  final id = int.tryParse(idInput);
  if (id == null) {
    print('Please enter a valid number.\n');
    return;
  }
  final error = taskService.completeTask(id);
  if (error != null) {
    print('Could not update task: $error\n');
  } else {
    print('Task marked as done.\n');
  }
}

String readLine(String prompt) {
  stdout.write(prompt);
  return stdin.readLineSync()?.trim() ?? '';
}
