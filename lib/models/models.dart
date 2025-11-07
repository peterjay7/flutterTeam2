import 'package:json_annotation/json_annotation.dart';

part 'models.g.dart';

@JsonSerializable()
class Subtask {
  String id;
  String title;
  bool isCompleted;

  Subtask({
    required this.id,
    required this.title,
    this.isCompleted = false,
  });

  factory Subtask.fromJson(Map<String, dynamic> json) => _$SubtaskFromJson(json);
  Map<String, dynamic> toJson() => _$SubtaskToJson(this);
}

@JsonSerializable()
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

  factory TodoItem.fromJson(Map<String, dynamic> json) => _$TodoItemFromJson(json);
  Map<String, dynamic> toJson() => _$TodoItemToJson(this);
}