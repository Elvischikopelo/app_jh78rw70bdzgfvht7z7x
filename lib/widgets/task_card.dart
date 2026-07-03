import 'package:flutter/material.dart';
import '../models/task.dart';

class TaskCard extends StatelessWidget {
  final Task task;

  TaskCard({required this.task});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: ListTile(
        title: Text(task.title),
        subtitle: task.dueDate != null
            ? Text(task.dueDate!.toLocal().toString().split(' ')[0])
            : null,
        trailing: task.isCompleted
            ? Icon(Icons.check_circle, color: Colors.green)
            : Icon(Icons.circle_outlined),
        onTap: () => Navigator.pushNamed(context, '/task-detail', arguments: task),
      ),
    );
  }
}