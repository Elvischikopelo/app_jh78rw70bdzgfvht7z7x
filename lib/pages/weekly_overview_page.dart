import 'package:flutter/material.dart';
import '../services/local_storage_service.dart';
import '../models/task.dart';

class WeeklyOverviewPage extends StatefulWidget {
  @override
  _WeeklyOverviewPageState createState() => _WeeklyOverviewPageState();
}

class _WeeklyOverviewPageState extends State<WeeklyOverviewPage> {
  final LocalStorageService _storage = LocalStorageService();
  List<Task> _tasks = [];

  @override
  void initState() {
    super.initState();
    _loadTasks();
  }

  Future<void> _loadTasks() async {
    final tasks = await _storage.getTasks();
    final now = DateTime.now();
    final weekStart = now.subtract(Duration(days: now.weekday - 1));
    final weekEnd = weekStart.add(Duration(days: 7));
    setState(() {
      _tasks = tasks.where((task) =>
          task.dueDate != null &&
          task.dueDate!.isAfter(weekStart) &&
          task.dueDate!.isBefore(weekEnd)).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Weekly Overview')),
      body: _tasks.isEmpty
          ? Center(child: Text('No tasks this week'))
          : ListView.builder(
              itemCount: _tasks.length,
              itemBuilder: (context, index) => ListTile(
                title: Text(_tasks[index].title),
                subtitle: Text(_tasks[index].dueDate?.toLocal().toString() ?? ''),
              ),
            ),
    );
  }
}