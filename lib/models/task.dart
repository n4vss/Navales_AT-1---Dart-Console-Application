/// A single to-do item. Just data, no logic.
class Task {
  final int id;
  final String title;
  bool isDone;

  Task({
    required this.id,
    required this.title,
    this.isDone = false,
  });

  @override
  String toString() {
    final status = isDone ? '[x]' : '[ ]';
    return '$status ($id) $title';
  }
}
