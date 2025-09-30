import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/task.dart';
import '../providers/task_provider.dart';

class TaskItem extends StatelessWidget {
  final Task task;
  const TaskItem({super.key, required this.task});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<TaskProvider>(context, listen: false);

    return ListTile(
      leading: Checkbox(
        value: task.isDone,
        onChanged: (_) {
          provider.toggleDone(task.id);
        },
      ),
      title: Text(
        task.title,
        style: TextStyle(
          decoration: task.isDone ? TextDecoration.lineThrough : null,
        ),
      ),
      trailing: IconButton(
        icon: const Icon(Icons.delete),
        onPressed: () {
          provider.removeTask(task.id);
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: const Text("Item dihapus"),
              action: SnackBarAction(
                label: "Undo",
                onPressed: () {
                  provider.addTask(task.title);
                },
              ),
            ),
          );
        },
      ),
    );
  }
}
