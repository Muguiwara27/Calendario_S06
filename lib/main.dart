import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'theme/app_theme.dart';
import 'screens/weekly_calendar_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
      systemNavigationBarColor: Color(0xFF0F0F23),
      systemNavigationBarIconBrightness: Brightness.light,
    ),
  );
  runApp(const WeeklyCalendarApp());
}

class WeeklyCalendarApp extends StatelessWidget {
  const WeeklyCalendarApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calendario Semanal',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      home: const WeeklyCalendarScreen(),
    );
  }
}
