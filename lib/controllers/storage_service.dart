import 'dart:convert';
import 'dart:io';
import 'package:path_provider/path_provider.dart';
import '../models/models.dart';

class StorageService {
  Future<String> get _localPath async {
    final directory = await getApplicationDocumentsDirectory();
    return directory.path;
  }

  Future<File> get _localFile async {
    final path = await _localPath;
    return File('$path/todos.json');
  }

  Future<List<TodoItem>> readTodos() async {
    try {
      final file = await _localFile;
      final contents = await file.readAsString();
      final List<dynamic> json = jsonDecode(contents);
      return json.map((e) => TodoItem.fromJson(e)).toList();
    } catch (e) {
      return [];
    }
  }

  Future<File> writeTodos(List<TodoItem> todos) async {
    final file = await _localFile;
    final json = todos.map((e) => e.toJson()).toList();
    return file.writeAsString(jsonEncode(json));
  }
}
