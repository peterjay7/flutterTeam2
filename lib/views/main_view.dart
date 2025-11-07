import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:table_calendar/table_calendar.dart';
import '../controllers/todo_provider.dart';
import '../models/models.dart';

class MainView extends StatefulWidget {
  const MainView({super.key});

  @override
  State<MainView> createState() => _MainViewState();
}

class _MainViewState extends State<MainView> {
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;

  @override
  void initState() {
    super.initState();
    _selectedDay = _focusedDay;
  }

  List<TodoItem> _getEventsForDay(DateTime day, List<TodoItem> todos) {
    // Normalize both dates to avoid time-related issues
    final normalizedDay = DateTime(day.year, day.month, day.day);
    return todos.where((todo) {
      final todoDate = DateTime(todo.date.year, todo.date.month, todo.date.day);
      return isSameDay(todoDate, normalizedDay);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final todoProvider = Provider.of<TodoProvider>(context);
    final eventsForSelectedDay = _getEventsForDay(_selectedDay!, todoProvider.todos);

    return Scaffold(
      appBar: AppBar(
        title: const Text('ToDo Calendar'),
        actions: [
          IconButton(
            icon: const Icon(Icons.upload_file),
            onPressed: () async {
              await todoProvider.importTodos();
            },
          ),
          IconButton(
            icon: const Icon(Icons.download_file),
            onPressed: () async {
              await todoProvider.exportTodos();
            },
          ),
        ],
      ),
      body: Column(
        children: [
          TableCalendar(
            firstDay: DateTime.utc(2010, 10, 16),
            lastDay: DateTime.utc(2030, 3, 14),
            focusedDay: _focusedDay,
            selectedDayPredicate: (day) {
              return isSameDay(_selectedDay, day);
            },
            onDaySelected: (selectedDay, focusedDay) {
              setState(() {
                _selectedDay = selectedDay;
                _focusedDay = focusedDay;
              });
            },
            eventLoader: (day) => _getEventsForDay(day, todoProvider.todos),
          ),
          const SizedBox(height: 8.0),
          Expanded(
            child: ListView.builder(
              itemCount: eventsForSelectedDay.length,
              itemBuilder: (context, index) {
                final event = eventsForSelectedDay[index];
                return Card(
                  child: ExpansionTile(
                    title: Text(event.title, style: TextStyle(decoration: event.isCompleted ? TextDecoration.lineThrough : null)),
                    subtitle: Text(event.notice),
                    trailing: IconButton(
                      icon: const Icon(Icons.edit),
                      onPressed: () {
                        _showEditTodoDialog(context, todoProvider, event);
                      },
                    ),
                    children: [
                      ...event.subtasks.map((subtask) {
                        return CheckboxListTile(
                          title: Text(subtask.title, style: TextStyle(decoration: subtask.isCompleted ? TextDecoration.lineThrough : null)),
                          value: subtask.isCompleted,
                          onChanged: (value) {
                            todoProvider.toggleSubtask(event.id, subtask.id);
                          },
                        );
                      }).toList(),
                      ListTile(
                        title: const Text('Add Subtask'),
                        leading: const Icon(Icons.add),
                        onTap: () {
                          _showAddSubtaskDialog(context, todoProvider, event.id);
                        },
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          _showAddTodoDialog(context, todoProvider);
        },
        child: const Icon(Icons.add),
      ),
    );
  }

  void _showAddTodoDialog(BuildContext context, TodoProvider todoProvider) {
    final titleController = TextEditingController();
    final noticeController = TextEditingController();
    final scoreController = TextEditingController();
    final soloistController = TextEditingController();
    String category = 'Work'; // Default category

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Add ToDo'),
          content: StatefulBuilder(
            builder: (BuildContext context, StateSetter setState) {
              return SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(controller: titleController, decoration: const InputDecoration(labelText: 'Title')),
                    TextField(controller: noticeController, decoration: const InputDecoration(labelText: 'Notice')),
                    TextField(controller: scoreController, decoration: const InputDecoration(labelText: 'Score')),
                    TextField(controller: soloistController, decoration: const InputDecoration(labelText: 'Soloist')),
                    DropdownButton<String>(
                      value: category,
                      onChanged: (String? newValue) {
                        setState(() {
                          category = newValue!;
                        });
                      },
                      items: <String>['Work', 'Personal'].map<DropdownMenuItem<String>>((String value) {
                        return DropdownMenuItem<String>(value: value, child: Text(value));
                      }).toList(),
                    ),
                  ],
                ),
              );
            },
          ),
          actions: [
            TextButton(onPressed: () => Navigator.of(context).pop(), child: const Text('Cancel')),
            TextButton(
              onPressed: () {
                todoProvider.addTodo(
                  titleController.text,
                  _selectedDay!,
                  noticeController.text,
                  scoreController.text,
                  soloistController.text,
                  category,
                );
                Navigator.of(context).pop();
              },
              child: const Text('Add'),
            ),
          ],
        );
      },
    );
  }

  void _showEditTodoDialog(BuildContext context, TodoProvider todoProvider, TodoItem todo) {
    final titleController = TextEditingController(text: todo.title);
    final noticeController = TextEditingController(text: todo.notice);
    final scoreController = TextEditingController(text: todo.score);
    final soloistController = TextEditingController(text: todo.soloist);
    String category = todo.category;

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Edit ToDo'),
          content: StatefulBuilder(
            builder: (BuildContext context, StateSetter setState) {
              return SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(controller: titleController, decoration: const InputDecoration(labelText: 'Title')),
                    TextField(controller: noticeController, decoration: const InputDecoration(labelText: 'Notice')),
                    TextField(controller: scoreController, decoration: const InputDecoration(labelText: 'Score')),
                    TextField(controller: soloistController, decoration: const InputDecoration(labelText: 'Soloist')),
                    DropdownButton<String>(
                      value: category,
                      onChanged: (String? newValue) {
                        setState(() {
                          category = newValue!;
                        });
                      },
                      items: <String>['Work', 'Personal'].map<DropdownMenuItem<String>>((String value) {
                        return DropdownMenuItem<String>(value: value, child: Text(value));
                      }).toList(),
                    ),
                  ],
                ),
              );
            },
          ),
          actions: [
            TextButton(onPressed: () => Navigator.of(context).pop(), child: const Text('Cancel')),
            TextButton(
              onPressed: () {
                final updatedTodo = TodoItem(
                  id: todo.id,
                  title: titleController.text,
                  date: todo.date, // Keep original date
                  notice: noticeController.text,
                  score: scoreController.text,
                  soloist: soloistController.text,
                  category: category,
                  subtasks: todo.subtasks,
                  createdAt: todo.createdAt,
                  isCompleted: todo.isCompleted,
                );
                todoProvider.updateTodo(updatedTodo);
                Navigator.of(context).pop();
              },
              child: const Text('Save'),
            ),
          ],
        );
      },
    );
  }

  void _showAddSubtaskDialog(BuildContext context, TodoProvider todoProvider, String todoId) {
    final subtaskTitleController = TextEditingController();
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Add Subtask'),
          content: TextField(
            controller: subtaskTitleController,
            decoration: const InputDecoration(labelText: 'Subtask Title'),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.of(context).pop(), child: const Text('Cancel')),
            TextButton(
              onPressed: () {
                if (subtaskTitleController.text.isNotEmpty) {
                  todoProvider.addSubtask(todoId, subtaskTitleController.text);
                }
                Navigator.of(context).pop();
              },
              child: const Text('Add'),
            ),
          ],
        );
      },
    );
  }
}
