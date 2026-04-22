import 'package:flutter/material.dart';

class TodoList extends StatefulWidget {
  const TodoList({super.key});

  @override
  State<TodoList> createState() => _TodoListState();
}

class _TodoListState extends State<TodoList> {
  // Track tasks with their completion status
  final List<Map<String, dynamic>> _allTasks = [
    {'task': 'Complete Flutter assignment', 'completed': false},
    {'task': 'Review mobile app development concepts', 'completed': false},
    {'task': 'Prepare for tomorrow\'s evaluation', 'completed': false},
    {'task': 'Submit project documentation', 'completed': false},
    {'task': 'Test the application', 'completed': false},
  ];

  final TextEditingController _taskController = TextEditingController();

  void _addTask() {
    if (_taskController.text.trim().isNotEmpty) {
      setState(() {
        _allTasks.insert(0, {
          'task': _taskController.text.trim(),
          'completed': false,
        });
        _taskController.clear();
      });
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
                      onChanged: (bool? value) {
                        setState(() {
                          task['completed'] = value ?? false;
                        });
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
