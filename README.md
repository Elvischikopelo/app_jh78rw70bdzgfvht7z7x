# Todo App

A feature-rich Flutter todo application with habit tracking, focus mode, and analytics.

## Features

- **Today's Flow**: View tasks due today
- **Task Management**: Create, view, and manage tasks with due dates, priorities, and categories
- **Weekly Overview**: See tasks scheduled for the current week
- **Habit Tracker**: Track daily habits with streak counting
- **Focus Mode**: Pomodoro-style timer for focused work sessions
- **Analytics Dashboard**: Visualize task completion rates
- **Profile & Settings**: Customize dark mode and notification preferences
- **Local Storage**: All data persisted using SharedPreferences
- **Theming**: Light and dark themes with custom typography

## Project Structure

```
lib/
├── main.dart                 # App entry point and theme definitions
├── models/
│   ├── task.dart             # Task model
│   └── habit.dart            # Habit model
├── services/
│   ├── local_storage_service.dart  # SharedPreferences CRUD operations
│   └── notification_service.dart   # Local notifications setup
├── pages/
│   ├── today_flow_page.dart        # Today's tasks view
│   ├── task_creation_page.dart     # New task form
│   ├── task_detail_page.dart       # Task details view
│   ├── weekly_overview_page.dart   # Weekly task view
│   ├── habit_tracker_page.dart     # Habit tracking view
│   ├── focus_mode_page.dart        # Pomodoro timer
│   ├── analytics_dashboard_page.dart # Completion analytics
│   └── profile_settings_page.dart  # User settings
└── widgets/
    ├── task_card.dart         # Task list tile widget
    └── habit_card.dart        # Habit list tile widget
```

## Getting Started

### Prerequisites

- Flutter SDK (>=3.0.0)
- Dart SDK
- An IDE (VS Code, Android Studio, etc.)

### Installation

1. Clone the repository:
   ```bash
   git clone https://github.com/yourusername/todo-app.git
   cd todo-app
   ```

2. Install dependencies:
   ```bash
   flutter pub get
   ```

3. Run the app:
   ```bash
   flutter run
   ```

## Dependencies

- [google_fonts](https://pub.dev/packages/google_fonts) - Typography
- [shared_preferences](https://pub.dev/packages/shared_preferences) - Local storage
- [flutter_local_notifications](https://pub.dev/packages/flutter_local_notifications) - Notifications
- [uuid](https://pub.dev/packages/uuid) - Unique IDs

## License

This project is open-source and available under the MIT License.
