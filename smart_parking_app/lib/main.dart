import 'package:flutter/material.dart';
import 'theme/app_theme.dart';
import 'screens/settings_screen.dart';
import 'screens/login_screen.dart';
import 'screens/home_screen.dart';
import 'screens/reserve_screen.dart';
import 'screens/history_screen.dart';

void main() {
  runApp(const SmartParkingApp());
}

class SmartParkingApp extends StatelessWidget {
  const SmartParkingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Smart Parking',
      theme: AppTheme.darkTheme,
      debugShowCheckedModeBanner: false,
      initialRoute: '/login',
      routes: {
        '/login': (context) => const LoginScreen(),
        '/settings': (context) => const SettingsScreen(),
        '/home': (context) => const HomeScreen(),
        '/reserve': (context) => const ReserveScreen(),
        '/history': (context) => const HistoryScreen(),
      },
    );
  }
}
