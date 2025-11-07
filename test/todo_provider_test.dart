import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:team2/controllers/todo_provider.dart';
import 'package:team2/controllers/storage_service.dart';
import 'package:team2/models/models.dart';
import 'dart:io'; // Import dart:io

// Create a mock class for StorageService
class MockStorageService extends Mock implements StorageService {}

void main() {
  group('TodoProvider', () {
    late TodoProvider todoProvider;
    late MockStorageService mockStorageService;

    setUp(() {
      mockStorageService = MockStorageService();
      // Stub the readTodos method to return an empty list initially
      when(mockStorageService.readTodos()).thenAnswer((_) async => []);
      // Stub the writeTodos method to return a Future<File>
      when(mockStorageService.writeTodos(any)).thenAnswer((_) async => Future.value(File('dummy_path.json')));

      todoProvider = TodoProvider();
      // Ensure initial load is complete
      todoProvider.addListener(() {}); // Add a listener to trigger notifyListeners
    });

    test('initial todos list is empty', () {
      expect(todoProvider.todos, isEmpty);
    });

    test('addTodo adds a new todo item and saves it', () async {
      todoProvider.addTodo('New Todo', DateTime.now(), 'Notice', 'Score', 'Soloist', 'Work');
      expect(todoProvider.todos.length, 1);
      expect(todoProvider.todos[0].title, 'New Todo');
      verify(mockStorageService.writeTodos(any)).called(1);
    });

    test('updateTodo updates an existing todo item and saves it', () async {
      todoProvider.addTodo('Old Todo', DateTime.now(), 'Notice', 'Score', 'Soloist', 'Work');
      final oldTodo = todoProvider.todos[0];
      final updatedTodo = TodoItem(
        id: oldTodo.id,
        title: 'Updated Todo',
        date: oldTodo.date,
        notice: 'Updated Notice',
        score: 'Updated Score',
        soloist: 'Updated Soloist',
        category: 'Personal',
        subtasks: oldTodo.subtasks,
        createdAt: oldTodo.createdAt,
      );
      todoProvider.updateTodo(updatedTodo);
      expect(todoProvider.todos[0].title, 'Updated Todo');
      expect(todoProvider.todos[0].category, 'Personal');
      verify(mockStorageService.writeTodos(any)).called(2); // 1 for add, 1 for update
    });

    test('deleteTodo removes a todo item and saves it', () async {
      todoProvider.addTodo('Todo to delete', DateTime.now(), 'Notice', 'Score', 'Soloist', 'Work');
      final todoId = todoProvider.todos[0].id;
      todoProvider.deleteTodo(todoId);
      expect(todoProvider.todos, isEmpty);
      verify(mockStorageService.writeTodos(any)).called(2); // 1 for add, 1 for delete
    });

    test('addSubtask adds a subtask to a todo item and saves it', () async {
      todoProvider.addTodo('Todo with subtask', DateTime.now(), 'Notice', 'Score', 'Soloist', 'Work');
      final todoId = todoProvider.todos[0].id;
      todoProvider.addSubtask(todoId, 'New Subtask');
      expect(todoProvider.todos[0].subtasks.length, 1);
      expect(todoProvider.todos[0].subtasks[0].title, 'New Subtask');
      verify(mockStorageService.writeTodos(any)).called(2);
    });

    test('toggleSubtask changes subtask completion status and updates parent todo', () async {
      todoProvider.addTodo('Todo with subtask', DateTime.now(), 'Notice', 'Score', 'Soloist', 'Work');
      final todoId = todoProvider.todos[0].id;
      todoProvider.addSubtask(todoId, 'Subtask 1');
      final subtaskId = todoProvider.todos[0].subtasks[0].id;

      // Initially not completed
      expect(todoProvider.todos[0].subtasks[0].isCompleted, false);
      expect(todoProvider.todos[0].isCompleted, false);

      todoProvider.toggleSubtask(todoId, subtaskId);

      // Now completed
      expect(todoProvider.todos[0].subtasks[0].isCompleted, true);
      expect(todoProvider.todos[0].isCompleted, true); // Parent should be completed if all subtasks are
      verify(mockStorageService.writeTodos(any)).called(3);
    });
  });
}
