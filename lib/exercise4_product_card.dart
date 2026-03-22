// Exercise 4 — Product Card

import 'package:flutter/material.dart';

class ProductCardScreen extends StatelessWidget {
  const ProductCardScreen({super.key});

  static const _themeColor = Color(0xFF7079F0);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const Icon(Icons.shopping_cart),
        title: const Text('Shop'),
        backgroundColor: _themeColor,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildProductCard(
            name: 'Wireless Speaker',
            description: 'Bluetooth 5.0',
            priceDollars: '\$49',
            priceCents: '.99',
            bgColor: const Color(0xFFFFCDD2),
            imageUrl:
                'https://m.media-amazon.com/images/I/71a1CXKHSfL._AC_UF894,1000_QL80_.jpg',
          ),
          const SizedBox(height: 16),
          _buildProductCard(
            name: 'Headphones Pro',
            description: 'Noise Cancelling',
            priceDollars: '\$89',
            priceCents: '.99',
            bgColor: const Color(0xFF2F59CE),
            imageUrl:
                'https://cdn-icons-png.flaticon.com/512/3100/3100472.png',
          ),
        ],
      ),
    );
  }

  Widget _buildProductCard({
    required String name,
    required String description,
    required String priceDollars,
    required String priceCents,
    required Color bgColor,
    required String imageUrl,
  }) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Column(
        children: [
          // Image Header
          Container(
            height: 150,
            width: double.infinity,
            decoration: BoxDecoration(
              color: bgColor,
              borderRadius:
                  const BorderRadius.vertical(top: Radius.circular(12)),
            ),
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Image.network(
                imageUrl,
                fit: BoxFit.contain,
              ),
            ),
          ),
          // Info Section
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            name,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            description,
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey.shade600,
                            ),
                          ),
                        ],
                      ),
                    ),
                    RichText(
                      text: TextSpan(
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF2E7D32),
                        ),
                        children: [
                          TextSpan(
                            text: priceDollars,
                            style: const TextStyle(fontSize: 22),
                          ),
                          TextSpan(
                            text: priceCents,
                            style: const TextStyle(fontSize: 14),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                // Add to Cart Button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.shopping_cart),
                    label: const Text('Add to Cart'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _themeColor,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
