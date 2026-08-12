# To-Do List Console App

A minimal Dart console app to-do list, built to demonstrate **Models**,
**Services**, and **Riverpod dependency injection** as simply as possible.

## Project structure

```
todo_console/
├── pubspec.yaml
├── bin/
│   └── main.dart              # console UI / entry point
└── lib/
    ├── models/
    │   └── task.dart           # Task data model
    ├── repositories/
    │   └── task_repository.dart # in-memory storage for tasks
    ├── services/
    │   └── task_service.dart    # business logic: add, list, complete
    └── providers/
        └── providers.dart       # the two Riverpod providers (DI wiring)
```

## How it maps to the requirements

- **Model**: `Task` (id, title, isDone) — plain data, no logic.
- **Service**: `TaskService` — validates input and updates tasks. It never
  touches storage directly, only through `TaskRepository`.
- **Riverpod**: `providers.dart` declares `taskRepositoryProvider` and
  `taskServiceProvider`. The service provider does
  `ref.watch(taskRepositoryProvider)` to get its repository instead of
  creating one itself — that's the dependency injection. `main.dart`
  creates a single `ProviderContainer` and reads `taskServiceProvider`
  from it once at startup.

## Running it locally

```bash
cd todo_console
dart pub get
dart run bin/main.dart
```

Menu:
```
1. Add a task
2. List all tasks
3. Mark a task as done
0. Exit
```