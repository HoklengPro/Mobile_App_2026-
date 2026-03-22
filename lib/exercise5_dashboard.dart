// Exercise 5 — Two-Column Dashboard

import 'package:flutter/material.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FB),
      appBar: AppBar(
        leading: const Icon(Icons.menu),
        title: const Text('Dashboard'),
        backgroundColor: const Color(0xFF5346E0),
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Greeting
            const Text(
              'Hello, Student! 👋',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            Text(
              "Here's your overview",
              style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
            ),
            const SizedBox(height: 16),
            // Dashboard Cards Row
            Row(
              children: [
                // Courses Card
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: const Color(0xFFD6E3FF),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Stack(
                      clipBehavior: Clip.none,
                      children: [
                        const Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '12',
                              style: TextStyle(
                                fontSize: 36,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF003E92),
                              ),
                            ),
                            Text(
                              'COURSES',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF003E92),
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              '3 in progress',
                              style: TextStyle(
                                fontSize: 12,
                                color: Color(0xFF4A90E2),
                              ),
                            ),
                          ],
                        ),
                        const Positioned(
                          top: -12,
                          right: -12,
                          child: Icon(
                            Icons.menu_book,
                            size: 30,
                            color: Color(0xFF90B4F8),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                // GPA Card
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFD6E8),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Stack(
                      clipBehavior: Clip.none,
                      children: [
                        const Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '3.8',
                              style: TextStyle(
                                fontSize: 36,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF880E4F),
                              ),
                            ),
                            Text(
                              'GPA',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF880E4F),
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              'Top 15%',
                              style: TextStyle(
                                fontSize: 12,
                                color: Color(0xFFAD1457),
                              ),
                            ),
                          ],
                        ),
                        const Positioned(
                          top: -12,
                          right: -12,
                          child: Icon(
                            Icons.emoji_events,
                            size: 30,
                            color: Color(0xFFF48FB1),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            // Activity List
            ListTile(
              leading: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: const Color(0xFFE3F2FD),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(Icons.access_time, color: Color(0xFF1976D2)),
              ),
              title: const Text('Recent Activity'),
              subtitle: const Text('2 new updates'),
              trailing: const Icon(Icons.chevron_right),
            ),
            ListTile(
              leading: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFF9C4),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(Icons.edit_note, color: Color(0xFFF57F17)),
              ),
              title: const Text('Assignments'),
              subtitle: const Text('3 pending'),
              trailing: const Icon(Icons.chevron_right),
            ),
            ListTile(
              leading: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: const Color(0xFFF5F5F5),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(Icons.settings, color: Color(0xFF616161)),
              ),
              title: const Text('Settings'),
              subtitle: const Text('Profile & prefs'),
              trailing: const Icon(Icons.chevron_right),
            ),
          ],
        ),
      ),
    );
  }
}
