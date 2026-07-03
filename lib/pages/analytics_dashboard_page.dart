import 'package:flutter/material.dart';
import '../services/local_storage_service.dart';
import '../models/task.dart';

class AnalyticsDashboardPage extends StatefulWidget {
  @override
  _AnalyticsDashboardPageState createState() => _AnalyticsDashboardPageState();
}

class _AnalyticsDashboardPageState extends State<AnalyticsDashboardPage> {
  final LocalStorageService _storage = LocalStorageService();
  List<Task> _tasks = [];

  @override
  void initState() {
    super.initState();
    _loadTasks();
  }

  Future<void> _loadTasks() async {
    final tasks = await _storage.getTasks();
    setState(() => _tasks = tasks);
  }

  int get _completedTasks => _tasks.where((t) => t.isCompleted).length;
  int get _pendingTasks => _tasks.where((t) => !t.isCompleted).length;
  double get _completionRate => _tasks.isEmpty ? 0 : _completedTasks / _tasks.length;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Analytics')),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Task Completion', style: Theme.of(context).textTheme.titleLarge),
            SizedBox(height: 10),
            LinearProgressIndicator(value: _completionRate),
            SizedBox(height: 10),
            Text('Completed: $_completedTasks'),
            Text('Pending: $_pendingTasks'),
            Text('Completion Rate: ${(_completionRate * 100).toStringAsFixed(1)}%'),
          ],
        ),
      ),
    );
  }
}