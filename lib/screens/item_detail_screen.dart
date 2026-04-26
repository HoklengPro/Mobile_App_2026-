import 'package:flutter/material.dart';

class ItemDetailScreen extends StatelessWidget {
  final String id;

  const ItemDetailScreen({super.key, required this.id});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Item Detail: $id')),
      body: Center(
        child: Text('Viewing item ID: $id\n(Deep link support enabled)', textAlign: TextAlign.center),
      ),
    );
  }
}
