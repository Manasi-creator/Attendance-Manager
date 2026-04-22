import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class TodoList extends StatefulWidget {
  const TodoList({super.key});

  @override
  State<TodoList> createState() => _TodoListState();
}

class _TodoListState extends State<TodoList> {
  // Track tasks with their completion status
  List<Map<String, dynamic>> _allTasks = [
    {'task': 'Complete Flutter assignment', 'completed': false},
    {'task': 'Review mobile app development concepts', 'completed': false},
    {'task': 'Prepare for tomorrow\'s evaluation', 'completed': false},
    {'task': 'Submit project documentation', 'completed': false},
    {'task': 'Test the application', 'completed': false},
  ];

  final TextEditingController _taskController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadTasks();
  }

  // Load tasks from shared preferences
  Future<void> _loadTasks() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final tasksJson = prefs.getString('todo_tasks');
      if (tasksJson != null) {
        final List<dynamic> decoded = jsonDecode(tasksJson);
        setState(() {
          _allTasks = decoded.map((e) => Map<String, dynamic>.from(e)).toList();
        });
        print('Todo tasks loaded successfully');
      } else {
        print('No saved todo tasks found, using defaults');
      }
    } catch (e) {
      print('Error loading todo tasks: $e');
    }
  }

  // Save tasks to shared preferences
  Future<void> _saveTasks() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final tasksJson = jsonEncode(_allTasks);
      await prefs.setString('todo_tasks', tasksJson);
      print('Todo tasks saved successfully');
    } catch (e) {
      print('Error saving todo tasks: $e');
    }
  }

  void _addTask() async {
    if (_taskController.text.trim().isNotEmpty) {
      setState(() {
        _allTasks.insert(0, {
          'task': _taskController.text.trim(),
          'completed': false,
        });
        _taskController.clear();
      });
      await _saveTasks();
    }
  }

  @override
  Widget build(BuildContext context) {
    // Separate tasks into done and undone lists without using sort function
    final List<Map<String, dynamic>> _undoneList = [];
    final List<Map<String, dynamic>> _doneList = [];

    for (var task in _allTasks) {
      if (task['completed']) {
        _doneList.add(task);
      } else {
        _undoneList.add(task);
      }
    }

    // Combine lists: undone first, then done
    final List<Map<String, dynamic>> _displayList = [..._undoneList, ..._doneList];

    return Scaffold(
      appBar: AppBar(
        leading: BackButton(),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text("Todo List"),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _taskController,
                    decoration: InputDecoration(
                      labelText: 'Enter new task',
                      labelStyle: TextStyle(fontWeight: FontWeight.bold),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 10),
                ElevatedButton(
                  onPressed: _addTask,
                  child: Text('Add'),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: _displayList.length,
              itemBuilder: (context, index) {
                final task = _displayList[index];
                final isCompleted = task['completed'] as bool;
                final taskName = task['task'] as String;

                return Container(
                  margin: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: isCompleted ? Colors.green : null,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Colors.grey),
                  ),
                  child: ListTile(
                    leading: Checkbox(
                      value: isCompleted,
                      onChanged: (bool? value) async {
                        setState(() {
                          task['completed'] = value ?? false;
                        });
                        await _saveTasks();
                      },
                    ),
                    title: Text(
                      taskName,
                      style: TextStyle(
                        color: isCompleted ? Colors.white : Colors.black,
                        decoration: isCompleted
                            ? TextDecoration.lineThrough
                            : TextDecoration.none,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
