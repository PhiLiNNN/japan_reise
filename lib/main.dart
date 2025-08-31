import 'package:flutter/material.dart';
import 'features/home/home_screen.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FoodWeek',
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorScheme: (() {
          const draculaBackground = Color(0xFF282A36);
          const draculaSurface = Color(0xFF44475A);
          const draculaText = Color(0xFFF8F8F2);
          const draculaPurple = Color(0xFFBD93F9);
          const draculaPink = Color(0xFFFF79C6);
          const draculaCyan = Color(0xFF8BE9FD);
          const draculaRed = Color(0xFFFF5555);

          final base = ColorScheme.fromSeed(
            seedColor: draculaPurple,
            brightness: Brightness.dark,
          );

          return base.copyWith(
            primary: draculaPurple,
            secondary: draculaPink,
            tertiary: draculaCyan,
            error: draculaRed,
            surface: draculaBackground,
            onSurface: draculaText,
          );
        })(),
        scaffoldBackgroundColor: const Color(0xFF282A36),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFBD93F9),
          foregroundColor: Color(0xFFF8F8F2),
        ),
        floatingActionButtonTheme: const FloatingActionButtonThemeData(
          backgroundColor: Color(0xFF50FA7B),
          foregroundColor: Color(0xFF282A36),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFFFF79C6),
            foregroundColor: const Color(0xFFF8F8F2),
          ),
        ),
      ),
      home: const HomeScreen(),
    );
  }
}
