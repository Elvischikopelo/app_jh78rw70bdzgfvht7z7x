class Habit {

  final String id;
  String name;
  String description;
  String frequency; // 'daily', 'weekly', 'monthly'
  List<DateTime> completionDates;
  DateTime createdAt;

  Habit({
    required this.id,
    required this.name,
    this.description = '',
    this.frequency = 'daily',
    this.completionDates = const [],
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  int get streak {
    if (completionDates.isEmpty) return 0;
    var sortedDates = List<DateTime>.from(completionDates)..sort((a, b) => b.compareTo(a));
    int streak = 1;
    for (int i = 0; i < sortedDates.length - 1; i++) {
      var diff = sortedDates[i].difference(sortedDates[i + 1]).inDays;
      if (diff == 1) {
        streak++;
      } else {
        break;
      }
    }
    return streak;
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'frequency': frequency,
      'completionDates': completionDates.map((d) => d.toIso8601String()).toList(),
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory Habit.fromJson(Map<String, dynamic> json) {
    return Habit(
      id: json['id'],
      name: json['name'],
      description: json['description'] ?? '',
      frequency: json['frequency'] ?? 'daily',
      completionDates: (json['completionDates'] as List<dynamic>)
          .map((d) => DateTime.parse(d))
          .toList(),
      createdAt: DateTime.parse(json['createdAt']),
    );
  }
}