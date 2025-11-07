import 'package:flutter/material.dart';
import '../models/models.dart';
import 'package:uuid/uuid.dart';

class TodoProvider extends ChangeNotifier {
  final List<TodoItem> _todos = [];
  List<TodoItem> get todos => _todos;

  void addTodo(String title, DateTime date, String notice, String score, String soloist, String category) {
    final newTodo = TodoItem(
      id: Uuid().v4(),
      title: title,
      date: date,
      notice: notice,
      score: score,
      soloist: soloist,
      category: category,
      subtasks: [],
      createdAt: DateTime.now(),
    );
    _todos.add(newTodo);
    _todos.sort((a, b) => a.createdAt.compareTo(b.createdAt));
    notifyListeners();
  }

  void updateTodo(TodoItem updatedTodo) {
    final index = _todos.indexWhere((todo) => todo.id == updatedTodo.id);
    if (index != -1) {
      _todos[index] = updatedTodo;
      notifyListeners();
    }
  }

  void deleteTodo(String id) {
    _todos.removeWhere((todo) => todo.id == id);
    notifyListeners();
  }

  void addSubtask(String todoId, String subtaskTitle) {
    final todo = _todos.firstWhere((todo) => todo.id == todoId);
    if (todo.subtasks.length < 10) {
      final newSubtask = Subtask(
        id: Uuid().v4(),
        title: subtaskTitle,
      );
      todo.subtasks.add(newSubtask);
      notifyListeners();
    }
  }

  void toggleSubtask(String todoId, String subtaskId) {
    final todo = _todos.firstWhere((todo) => todo.id == todoId);
    final subtask = todo.subtasks.firstWhere((subtask) => subtask.id == subtaskId);
    subtask.isCompleted = !subtask.isCompleted;

    if (todo.subtasks.every((subtask) => subtask.isCompleted)) {
      todo.isCompleted = true;
    } else {
      todo.isCompleted = false;
    }
    notifyListeners();
  }
}
