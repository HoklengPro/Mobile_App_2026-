import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile Screen')),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isWide = constraints.maxWidth >= 600;
          // TODO: show 1-column when false, 2-column when true
          if (isWide) {
            return Row(
              children: [
                Expanded(child: Container(color: Colors.blue[100], child: const Center(child: Text('Left Column')))),
                Expanded(child: Container(color: Colors.blue[200], child: const Center(child: Text('Right Column')))),
              ],
            );
          } else {
            return Column(
              children: [
                Expanded(child: Container(color: Colors.blue[100], child: const Center(child: Text('Top Column')))),
                Expanded(child: Container(color: Colors.blue[200], child: const Center(child: Text('Bottom Column')))),
              ],
            );
          }
        },
      ),
    );
  }
}
