import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'pages/today_flow_page.dart';
import 'pages/task_creation_page.dart';
import 'pages/task_detail_page.dart';
import 'pages/weekly_overview_page.dart';
import 'pages/habit_tracker_page.dart';
import 'pages/focus_mode_page.dart';
import 'pages/analytics_dashboard_page.dart';
import 'pages/profile_settings_page.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Todo App',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.light,
      home: TodayFlowPage(),
    );
  }
}

class AppTheme {
  static final ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.light(
      primary: Color(0xFFE07A5F),
      onPrimary: Color(0xFFFFFFFF),
      primaryContainer: Color(0xFFFDE8E0),
      onPrimaryContainer: Color(0xFF5C2E1F),
      secondary: Color(0xFF3D405B),
      onSecondary: Color(0xFFFFFFFF),
      secondaryContainer: Color(0xFFE0E1E8),
      onSecondaryContainer: Color(0xFF1C1D2B),
      surface: Color(0xFFFFFFFF),
      onSurface: Color(0xFF2D2A24),
      surfaceVariant: Color(0xFFF0EBE0),
      onSurfaceVariant: Color(0xFF5C574E),
      background: Color(0xFFFDFBF7),
      onBackground: Color(0xFF2D2A24),
      error: Color(0xFFE07A5F),
      onError: Color(0xFFFFFFFF),
      outline: Color(0xFFD6CFC2),
    ),
    textTheme: GoogleFonts.nunitoTextTheme().copyWith(
      headlineLarge: GoogleFonts.dmSerifDisplay(
        fontSize: 36,
        fontWeight: FontWeight.w400,
        height: 1.15,
      ),
      headlineMedium: GoogleFonts.dmSerifDisplay(
        fontSize: 30,
        fontWeight: FontWeight.w400,
        height: 1.2,
      ),
      headlineSmall: GoogleFonts.dmSerifDisplay(
        fontSize: 26,
        fontWeight: FontWeight.w400,
        height: 1.25,
      ),
      titleLarge: GoogleFonts.nunito(
        fontSize: 18,
        fontWeight: FontWeight.w700,
        height: 1.3,
      ),
      titleMedium: GoogleFonts.nunito(
        fontSize: 16,
        fontWeight: FontWeight.w700,
        height: 1.35,
      ),
      titleSmall: GoogleFonts.nunito(
        fontSize: 14,
        fontWeight: FontWeight.w700,
        height: 1.4,
      ),
      bodyLarge: GoogleFonts.nunito(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        height: 1.5,
      ),
      bodyMedium: GoogleFonts.nunito(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        height: 1.5,
      ),
      bodySmall: GoogleFonts.nunito(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        height: 1.5,
      ),
      labelLarge: GoogleFonts.jetBrainsMono(
        fontSize: 13,
        fontWeight: FontWeight.w500,
        height: 1.3,
      ),
      labelMedium: GoogleFonts.jetBrainsMono(
        fontSize: 11,
        fontWeight: FontWeight.w500,
        height: 1.3,
      ),
      labelSmall: GoogleFonts.jetBrainsMono(
        fontSize: 10,
        fontWeight: FontWeight.w500,
        height: 1.3,
      ),
    ),
  );

  static final ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    colorScheme: ColorScheme.dark(
      primary: Color(0xFFE8A08B),
      onPrimary: Color(0xFF3D1F14),
      primaryContainer: Color(0xFF5C2E1F),
      onPrimaryContainer: Color(0xFFFDE8E0),
      secondary: Color(0xFFA0A3B5),
      onSecondary: Color(0xFF1C1D2B),
      secondaryContainer: Color(0xFF2D2E3D),
      onSecondaryContainer: Color(0xFFE0E1E8),
      surface: Color(0xFF24221E),
      onSurface: Color(0xFFE8E2D6),
      surfaceVariant: Color(0xFF33302B),
      onSurfaceVariant: Color(0xFFC2BCB0),
      background: Color(0xFF1A1815),
      onBackground: Color(0xFFE8E2D6),
      error: Color(0xFFE8A08B),
      onError: Color(0xFF3D1F14),
      outline: Color(0xFF4D4942),
    ),
    textTheme: GoogleFonts.nunitoTextTheme(ThemeData.dark().textTheme).copyWith(
      headlineLarge: GoogleFonts.dmSerifDisplay(
        fontSize: 36,
        fontWeight: FontWeight.w400,
        height: 1.15,
      ),
      headlineMedium: GoogleFonts.dmSerifDisplay(
        fontSize: 30,
        fontWeight: FontWeight.w400,
        height: 1.2,
      ),
      headlineSmall: GoogleFonts.dmSerifDisplay(
        fontSize: 26,
        fontWeight: FontWeight.w400,
        height: 1.25,
      ),
      titleLarge: GoogleFonts.nunito(
        fontSize: 18,
        fontWeight: FontWeight.w700,
        height: 1.3,
      ),
      titleMedium: GoogleFonts.nunito(
        fontSize: 16,
        fontWeight: FontWeight.w700,
        height: 1.35,
      ),
      titleSmall: GoogleFonts.nunito(
        fontSize: 14,
        fontWeight: FontWeight.w700,
        height: 1.4,
      ),
      bodyLarge: GoogleFonts.nunito(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        height: 1.5,
      ),
      bodyMedium: GoogleFonts.nunito(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        height: 1.5,
      ),
      bodySmall: GoogleFonts.nunito(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        height: 1.5,
      ),
      labelLarge: GoogleFonts.jetBrainsMono(
        fontSize: 13,
        fontWeight: FontWeight.w500,
        height: 1.3,
      ),
      labelMedium: GoogleFonts.jetBrainsMono(
        fontSize: 11,
        fontWeight: FontWeight.w500,
        height: 1.3,
      ),
      labelSmall: GoogleFonts.jetBrainsMono(
        fontSize: 10,
        fontWeight: FontWeight.w500,
        height: 1.3,
      ),
    ),
  );
}