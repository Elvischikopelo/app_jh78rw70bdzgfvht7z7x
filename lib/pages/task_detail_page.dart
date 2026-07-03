import 'package:flutter/material.dart';
import '../models/task.dart';

class TaskDetailPage extends StatelessWidget {
  final Task task;

  TaskDetailPage({required this.task});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(task.title)),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(task.description, style: Theme.of(context).textTheme.bodyLarge),
            SizedBox(height: 10),
            if (task.dueDate != null)
              Text('Due: ${task.dueDate!.toLocal()}'),
            Text('Priority: ${task.priority == 0 ? 'Low' : task.priority == 1 ? 'Medium' : 'High'}'),
            if (task.category != null)
              Text('Category: ${task.category}'),
            Text('Completed: ${task.isCompleted ? 'Yes' : 'No'}'),
          ],
        ),
      ),
    );
  }
}