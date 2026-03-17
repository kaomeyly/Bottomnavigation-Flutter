import 'package:flutter/material.dart';

import 'dbhelper.dart';
import 'task_model.dart';

class TaskPageScreen extends StatefulWidget {
  const TaskPageScreen({super.key});

  @override
  State<TaskPageScreen> createState() => _TaskPageScreenState();
}

class _TaskPageScreenState extends State<TaskPageScreen> {
  List<Task> tasks = [];
  final TextEditingController _taskController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadTasks();
  }

  Future<void> _loadTasks() async {
    final data = await DBHelper.getTasks();
    if (!mounted) return;
    setState(() => tasks = data);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tasks Page')),
      body: tasks.isEmpty
          ? const Center(child: Text('No tasks yet'))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: tasks.length,
              itemBuilder: (context, index) {
                return _taskItem(tasks[index]);
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddTaskSheet(context),
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _taskItem(Task task) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      height: 60,
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Checkbox(
            value: task.isDone,
            onChanged: (value) async {
              setState(() => task.isDone = value!);
              await DBHelper.updateTask(task);
            },
          ),
          Expanded(
            child: Text(
              task.title,
              style: TextStyle(
                fontSize: 16,
                decoration: task.isDone ? TextDecoration.lineThrough : null,
              ),
            ),
          ),
          if (task.isDone) const Icon(Icons.check_circle, color: Colors.green),
        ],
      ),
    );
  }

  void _showAddTaskSheet(BuildContext parentContext) {
    showModalBottomSheet(
      context: parentContext,
      isScrollControlled: true,
      builder: (context) {
        return Padding(
          padding: EdgeInsets.only(
            left: 20,
            right: 20,
            top: 20,
            bottom: MediaQuery.of(context).viewInsets.bottom + 20,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: _taskController,
                decoration: const InputDecoration(hintText: 'Enter task'),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                child: const Text('Add Task'),
                onPressed: () async {
                  if (_taskController.text.trim().isEmpty) return;

                  final task = Task(title: _taskController.text.trim());

                  final savedTask = await DBHelper.insertTask(task);

                  if (!mounted) return;

                  setState(() {
                    tasks.insert(0, savedTask);
                  });

                  _taskController.clear();
                  Navigator.pop(parentContext);
                },
              ),
            ],
          ),
        );
      },
    );
  }
}
