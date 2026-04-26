import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'checkout_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  // Exercise 4: Return result from checkout
  Future<void> openCheckout(BuildContext context) async {
    final result = await Navigator.push<String>(
      context,
      MaterialPageRoute(builder: (_) => const CheckoutScreen()),
    );
    // TODO: show snackbar when result == 'success'
    if (result == 'success' && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Checkout successful!')),
      );
    } else if (result != null && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Checkout returned: $result')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home Screen')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () => context.go('/profile'),
              child: const Text('Go to Profile (Exercise 1)'),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => context.go('/home/item/42'),
              child: const Text('Go to Item 42 (Exercise 3)'),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => openCheckout(context),
              child: const Text('Open Checkout (Exercise 4)'),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => context.go('/catalog'),
              child: const Text('Go to Catalog (Exercise 5)'),
            ),
          ],
        ),
      ),
    );
  }
}
