import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
import '../models/models.dart';

class MainView extends StatefulWidget {
  const MainView({super.key});

  @override
  State<MainView> createState() => _MainViewState();
}

class _MainViewState extends State<MainView> {
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;
  Map<DateTime, List<TodoItem>> _events = {};

  @override
  void initState() {
    super.initState();
    _selectedDay = _focusedDay;
    // Dummy data
    _events = {
      DateTime.now().subtract(const Duration(days: 2)): [
        TodoItem(
          id: '1',
          title: 'Team Meeting',
          date: DateTime.now().subtract(const Duration(days: 2)),
          notice: 'Discuss project progress',
          score: 'N/A',
          soloist: 'N/A',
          category: 'Work',
          subtasks: [],
          createdAt: DateTime.now(),
        ),
      ],
      DateTime.now(): [
        TodoItem(
          id: '2',
          title: 'Buy groceries',
          date: DateTime.now(),
          notice: 'Milk, Bread, Eggs',
          score: 'N/A',
          soloist: 'N/A',
          category: 'Personal',
          subtasks: [
            Subtask(id: 's1', title: 'Buy milk'),
            Subtask(id: 's2', title: 'Buy bread'),
          ],
          createdAt: DateTime.now(),
        ),
      ],
    };
  }

  List<TodoItem> _getEventsForDay(DateTime day) {
    return _events[DateTime(day.year, day.month, day.day)] ?? [];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ToDo Calendar'),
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
            eventLoader: _getEventsForDay,
          ),
          const SizedBox(height: 8.0),
          Expanded(
            child: ListView.builder(
              itemCount: _getEventsForDay(_selectedDay!).length,
              itemBuilder: (context, index) {
                final event = _getEventsForDay(_selectedDay!)[index];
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
          // TODO: Implement add new todo
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
