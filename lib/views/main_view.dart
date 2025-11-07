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
    return todos.where((todo) => isSameDay(todo.date, day)).toList();
  }

  @override
  Widget build(BuildContext context) {
    final todoProvider = Provider.of<TodoProvider>(context);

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
              itemCount: _getEventsForDay(_selectedDay!, todoProvider.todos).length,
              itemBuilder: (context, index) {
                final event = _getEventsForDay(_selectedDay!, todoProvider.todos)[index];
                return Card(
                  child: ListTile(
                    title: Text(event.title),
                    subtitle: Text(event.notice),
                    onTap: () {
                      // TODO: Implement edit view
                    },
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
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: titleController,
                  decoration: const InputDecoration(labelText: 'Title'),
                ),
                TextField(
                  controller: noticeController,
                  decoration: const InputDecoration(labelText: 'Notice'),
                ),
                TextField(
                  controller: scoreController,
                  decoration: const InputDecoration(labelText: 'Score'),
                ),
                TextField(
                  controller: soloistController,
                  decoration: const InputDecoration(labelText: 'Soloist'),
                ),
                DropdownButton<String>(
                  value: category,
                  onChanged: (String? newValue) {
                    setState(() {
                      category = newValue!;
                    });
                  },
                  items: <String>['Work', 'Personal']
                      .map<DropdownMenuItem<String>>((String value) {
                    return DropdownMenuItem<String>(
                      value: value,
                      child: Text(value),
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text('Cancel'),
            ),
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
}
