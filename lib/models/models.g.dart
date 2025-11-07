// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Subtask _$SubtaskFromJson(Map<String, dynamic> json) => Subtask(
  id: json['id'] as String,
  title: json['title'] as String,
  isCompleted: json['isCompleted'] as bool? ?? false,
);

Map<String, dynamic> _$SubtaskToJson(Subtask instance) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'isCompleted': instance.isCompleted,
};

TodoItem _$TodoItemFromJson(Map<String, dynamic> json) => TodoItem(
  id: json['id'] as String,
  title: json['title'] as String,
  date: _dateTimeFromJson(json['date'] as String),
  notice: json['notice'] as String,
  score: json['score'] as String,
  soloist: json['soloist'] as String,
  category: json['category'] as String,
  isCompleted: json['isCompleted'] as bool? ?? false,
  subtasks: (json['subtasks'] as List<dynamic>)
      .map((e) => Subtask.fromJson(e as Map<String, dynamic>))
      .toList(),
  createdAt: _dateTimeFromJson(json['createdAt'] as String),
);

Map<String, dynamic> _$TodoItemToJson(TodoItem instance) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'date': _dateTimeToJson(instance.date),
  'notice': instance.notice,
  'score': instance.score,
  'soloist': instance.soloist,
  'category': instance.category,
  'isCompleted': instance.isCompleted,
  'subtasks': instance.subtasks.map((e) => e.toJson()).toList(),
  'createdAt': _dateTimeToJson(instance.createdAt),
};
