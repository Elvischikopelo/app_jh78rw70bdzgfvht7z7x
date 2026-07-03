import 'package:flutter/material.dart';
import '../models/habit.dart';

class HabitCard extends StatelessWidget {
  final Habit habit;
  final VoidCallback onToggle;

  HabitCard({required this.habit, required this.onToggle});

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final isCompletedToday = habit.completionDates.contains(today);

    return Card(
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: ListTile(
        title: Text(habit.name),
        subtitle: Text('Streak: ${habit.streak} days'),
        trailing: IconButton(
          icon: Icon(
            isCompletedToday ? Icons.check_circle : Icons.circle_outlined,
            color: isCompletedToday ? Colors.green : null,
          ),
          onPressed: onToggle,
        ),
      ),
    );
  }
}