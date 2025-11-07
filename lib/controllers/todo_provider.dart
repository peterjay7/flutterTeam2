import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'package:universal_html/html.dart' as html;
import '../models/models.dart';
import 'package:uuid/uuid.dart';
import 'storage_service.dart';

class TodoProvider extends ChangeNotifier {
  final StorageService _storageService = StorageService();
  List<TodoItem> _todos = [];
  List<TodoItem> get todos => _todos;

  TodoProvider() {
    _loadTodos();
  }

  Future<void> _loadTodos() async {
    _todos = await _storageService.readTodos();
    notifyListeners();
  }

  Future<void> _saveTodos() async {
    await _storageService.writeTodos(_todos);
  }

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
    _saveTodos();
    notifyListeners();
  }

  void updateTodo(TodoItem updatedTodo) {
    final index = _todos.indexWhere((todo) => todo.id == updatedTodo.id);
    if (index != -1) {
      _todos[index] = updatedTodo;
      _saveTodos();
      notifyListeners();
    }
  }

  void deleteTodo(String id) {
    _todos.removeWhere((todo) => todo.id == id);
    _saveTodos();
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
      _saveTodos();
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
    _saveTodos();
    notifyListeners();
  }

  Future<void> importTodos() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['json'],
    );

    if (result != null) {
      try {
        final content = utf8.decode(result.files.single.bytes!);
        final List<dynamic> json = jsonDecode(content);
        _todos = json.map((e) => TodoItem.fromJson(e)).toList();
        _saveTodos();
        notifyListeners();
      } catch (e) {
        // Handle error
      }
    }
  }

  Future<void> exportTodos() async {
    final json = jsonEncode(_todos.map((e) => e.toJson()).toList());
    final bytes = utf8.encode(json);
    final blob = html.Blob([bytes]);
    final url = html.Url.createObjectUrlFromBlob(blob);
    final anchor = html.AnchorElement(href: url)
      ..setAttribute("download", "todos.json")
      ..click();
    html.Url.revokeObjectUrl(url);
  }
}
