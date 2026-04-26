import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'screens/home_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/catalog_screen.dart';
import 'screens/item_detail_screen.dart';

void main() {
  runApp(const MyApp());
}

// Exercise 2 + 3: Route config skeleton
final router = GoRouter(
  initialLocation: '/home',
  routes: [
    GoRoute(
      path: '/home', 
      builder: (_, __) => const HomeScreen(),
    ),
    GoRoute(
      path: '/home/item/:id',
      builder: (_, state) {
        final id = state.pathParameters['id']!;
        // TODO: load item by id and render detail
        return ItemDetailScreen(id: id);
      },
    ),
    GoRoute(
      path: '/profile',
      builder: (_, __) => const ProfileScreen(),
    ),
    GoRoute(
      path: '/catalog',
      builder: (_, __) => const CatalogScreen(),
    ),
  ],
);

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Lab 04',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
      ),
      routerConfig: router,
    );
  }
}
