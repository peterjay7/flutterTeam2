import 'package:json_annotation/json_annotation.dart';

part 'models.g.dart';

// Helper functions for DateTime serialization
DateTime _dateTimeFromJson(String json) => DateTime.parse(json);
String _dateTimeToJson(DateTime dateTime) => dateTime.toIso8601String();

@JsonSerializable(explicitToJson: true)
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

@JsonSerializable(explicitToJson: true)
class TodoItem {
  String id;
  String title;
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  DateTime date;
  String notice;
  String score;
  String soloist;
  String category;
  bool isCompleted;
  List<Subtask> subtasks;
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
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

  static List<Subtask> _subtasksListFromJson(List<dynamic> json) =>
      json.map((e) => Subtask.fromJson(e as Map<String, dynamic>)).toList();

  static List<Map<String, dynamic>> _subtasksListToJson(List<Subtask> subtasks) =>
      subtasks.map((e) => e.toJson()).toList();
}
