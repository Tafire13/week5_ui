import 'package:flutter/material.dart';
import 'package:week5_ui/pages/main_screen.dart';

void main() {
  runApp(const MyApp());
}

class Skill {
  final String name;
  final int level;
  final IconData icon;
  Skill({required this.name, required this.level, required this.icon});
}

final List<Skill> mySkills = [
  Skill(name: 'Basketball', level: 3, icon: Icons.sports_baseball),
  Skill(name: 'Soccer', level: 3, icon: Icons.sports_soccer),
  Skill(name: 'Taekwondo', level: 1, icon: Icons.sports_martial_arts),
  Skill(name: 'Volleyball', level: 2, icon: Icons.sports_volleyball),
  Skill(name: 'Esports', level: 3, icon: Icons.sports_esports),
];

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = ColorScheme.fromSeed(
      seedColor: Colors.indigo,
    );
    return MaterialApp(
      title: 'Week 5 UI',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: colorScheme,
        appBarTheme: AppBarTheme(
          centerTitle: true,
          backgroundColor: colorScheme.primary,
          foregroundColor: colorScheme.onPrimary,
        ),
        cardTheme: const CardThemeData(
          elevation: 1,
          clipBehavior: Clip.antiAlias,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(16)),
          ),
        ),
      ),
      home: MainScreen(),
    );
  }
}
