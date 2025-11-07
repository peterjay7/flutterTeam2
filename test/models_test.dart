import 'package:flutter_test/flutter_test.dart';
import 'package:team2/models/models.dart';
import 'dart:convert';

void main() {
  group('Subtask', () {
    test('fromJson and toJson should work correctly', () {
      final subtask = Subtask(id: '1', title: 'Test Subtask', isCompleted: true);
      final json = subtask.toJson();
      final decodedSubtask = Subtask.fromJson(json);

      expect(decodedSubtask.id, '1');
      expect(decodedSubtask.title, 'Test Subtask');
      expect(decodedSubtask.isCompleted, true);
    });
  });

  group('TodoItem', () {
    test('fromJson and toJson should work correctly', () {
      final subtask = Subtask(id: 's1', title: 'Subtask 1', isCompleted: false);
      final todoItem = TodoItem(
        id: 't1',
        title: 'Test Todo',
        date: DateTime(2025, 11, 7),
        notice: 'Test Notice',
        score: 'Test Score',
        soloist: 'Test Soloist',
        category: 'Work',
        isCompleted: false,
        subtasks: [subtask],
        createdAt: DateTime(2025, 11, 6),
      );

      final json = todoItem.toJson();
      final decodedTodoItem = TodoItem.fromJson(json);

      expect(decodedTodoItem.id, 't1');
      expect(decodedTodoItem.title, 'Test Todo');
      expect(decodedTodoItem.date, DateTime(2025, 11, 7));
      expect(decodedTodoItem.notice, 'Test Notice');
      expect(decodedTodoItem.score, 'Test Score');
      expect(decodedTodoItem.soloist, 'Test Soloist');
      expect(decodedTodoItem.category, 'Work');
      expect(decodedTodoItem.isCompleted, false);
      expect(decodedTodoItem.subtasks.length, 1);
      expect(decodedTodoItem.subtasks[0].id, 's1');
      expect(decodedTodoItem.createdAt, DateTime(2025, 11, 6));
    });
  });
}
