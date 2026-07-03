import 'package:flutter/material.dart';
import '../services/local_storage_service.dart';
import '../models/task.dart';
import '../widgets/task_card.dart';

class TodayFlowPage extends StatefulWidget {
  @override
  _TodayFlowPageState createState() => _TodayFlowPageState();
}

class _TodayFlowPageState extends State<TodayFlowPage> {
  final LocalStorageService _storage = LocalStorageService();
  List<Task> _tasks = [];

  @override
  void initState() {
    super.initState();
    _loadTasks();
  }

  Future<void> _loadTasks() async {
    final tasks = await _storage.getTasks();
    setState(() {
      _tasks = tasks.where((task) =>
          task.dueDate != null &&
          task.dueDate!.day == DateTime.now().day &&
          task.dueDate!.month == DateTime.now().month &&
          task.dueDate!.year == DateTime.now().year).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Today\'s Flow'),
        actions: [
          IconButton(
            icon: Icon(Icons.add),
            onPressed: () => Navigator.pushNamed(context, '/create-task'),
          ),
        ],
      ),
      body: _tasks.isEmpty
          ? Center(child: Text('No tasks for today'))
          : ListView.builder(
              itemCount: _tasks.length,
              itemBuilder: (context, index) => TaskCard(task: _tasks[index]),
            ),
    );
  }
}