import 'package:flutter/material.dart';
import '../services/local_storage_service.dart';
import '../models/habit.dart';
import '../widgets/habit_card.dart';

class HabitTrackerPage extends StatefulWidget {
  @override
  _HabitTrackerPageState createState() => _HabitTrackerPageState();
}

class _HabitTrackerPageState extends State<HabitTrackerPage> {
  final LocalStorageService _storage = LocalStorageService();
  List<Habit> _habits = [];

  @override
  void initState() {
    super.initState();
    _loadHabits();
  }

  Future<void> _loadHabits() async {
    final habits = await _storage.getHabits();
    setState(() => _habits = habits);
  }

  Future<void> _toggleCompletion(Habit habit) async {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    if (!habit.completionDates.contains(today)) {
      habit.completionDates.add(today);
    } else {
      habit.completionDates.remove(today);
    }
    await _storage.saveHabits(_habits);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Habit Tracker')),
      body: _habits.isEmpty
          ? Center(child: Text('No habits yet'))
          : ListView.builder(
              itemCount: _habits.length,
              itemBuilder: (context, index) => HabitCard(
                habit: _habits[index],
                onToggle: () => _toggleCompletion(_habits[index]),
              ),
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddHabitDialog(),
        child: Icon(Icons.add),
      ),
    );
  }

  void _showAddHabitDialog() {
    final nameController = TextEditingController();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('New Habit'),
        content: TextField(
          controller: nameController,
          decoration: InputDecoration(labelText: 'Habit name'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel'),
          ),
          TextButton(
            onPressed: () async {
              if (nameController.text.isNotEmpty) {
                final habit = Habit(
                  id: DateTime.now().millisecondsSinceEpoch.toString(),
                  name: nameController.text,
                );
                _habits.add(habit);
                await _storage.saveHabits(_habits);
                setState(() {});
                Navigator.pop(context);
              }
            },
            child: Text('Add'),
          ),
        ],
      ),
    );
  }
}