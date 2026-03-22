import 'package:flutter/material.dart';
import 'exercise1_control_flow.dart';
import 'exercise2_oop.dart';
import 'exercise3_profile_card.dart';
import 'exercise4_product_card.dart';
import 'exercise5_dashboard.dart';

void main() {
  // Run Dart-only exercises in console
  print('--- Exercise 1: Control Flow ---');
  runExercise1();
  print('');
  print('--- Exercise 2: OOP Design ---');
  runExercise2();
  print('');

  // Launch Flutter app for UI exercises
  runApp(const Lab03App());
}

class Lab03App extends StatelessWidget {
  const Lab03App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lab 03 Exercises',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: Colors.blue,
        useMaterial3: true,
      ),
      home: const ExerciseMenu(),
    );
  }
}

class ExerciseMenu extends StatelessWidget {
  const ExerciseMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Lab 03 — Exercises'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildMenuItem(
            context,
            icon: Icons.code,
            title: 'Exercise 1 — Control Flow',
            subtitle: 'classifyScores (check console output)',
            onTap: () {},
          ),
          _buildMenuItem(
            context,
            icon: Icons.category,
            title: 'Exercise 2 — OOP Design',
            subtitle: 'Shape hierarchy (check console output)',
            onTap: () {},
          ),
          _buildMenuItem(
            context,
            icon: Icons.person,
            title: 'Exercise 3 — Profile Card',
            subtitle: 'Profile Card UI',
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (_) => const ProfileCardScreen()),
            ),
          ),
          _buildMenuItem(
            context,
            icon: Icons.shopping_bag,
            title: 'Exercise 4 — Product Card',
            subtitle: 'Product Card UI',
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (_) => const ProductCardScreen()),
            ),
          ),
          _buildMenuItem(
            context,
            icon: Icons.dashboard,
            title: 'Exercise 5 — Dashboard',
            subtitle: 'Two-Column Dashboard UI',
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (_) => const DashboardScreen()),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuItem(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return Card(
      child: ListTile(
        leading: Icon(icon, color: Colors.blue),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}
