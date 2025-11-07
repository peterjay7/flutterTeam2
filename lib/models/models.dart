class Subtask {
  String id;
  String title;
  bool isCompleted;

  Subtask({
    required this.id,
    required this.title,
    this.isCompleted = false,
  });
}

class TodoItem {
  String id;
  String title;
  DateTime date;
  String notice;
  String score;
  String soloist;
  String category;
  bool isCompleted;
  List<Subtask> subtasks;
  DateTime createdAt;

  TodoItem({
    required this.id,
    required this.title,
    required this.date,
    required this.notice,
    required this.score,
    required this.soloist,
    required this.category,
    this.isCompleted = false,
    required this.subtasks,
    required this.createdAt,
  });
}
