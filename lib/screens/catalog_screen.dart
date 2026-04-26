import 'package:flutter/material.dart';

enum UiState { loading, empty, error, data }

class CatalogScreen extends StatefulWidget {
  const CatalogScreen({super.key});

  @override
  State<CatalogScreen> createState() => _CatalogScreenState();
}

class _CatalogScreenState extends State<CatalogScreen> {
  UiState _currentState = UiState.data;

  // Exercise 5: Catalog states
  Widget buildCatalogBody(UiState state) {
    switch (state) {
      case UiState.loading:
        return const Center(child: CircularProgressIndicator());
      case UiState.empty:
        return const Center(child: Text('No products found'));
      case UiState.error:
        return const Center(child: Text('Something went wrong'));
      case UiState.data:
        // TODO: return GridView.builder for loaded products
        return GridView.builder(
          padding: const EdgeInsets.all(16),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
          ),
          itemCount: 10,
          itemBuilder: (context, index) {
            return Card(
              color: Colors.blue[100 * ((index % 9) + 1)],
              child: Center(child: Text('Product $index')),
            );
          },
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Catalog Screen'),
        actions: [
          DropdownButton<UiState>(
            value: _currentState,
            onChanged: (UiState? newValue) {
              if (newValue != null) {
                setState(() {
                  _currentState = newValue;
                });
              }
            },
            items: UiState.values.map<DropdownMenuItem<UiState>>((UiState value) {
              return DropdownMenuItem<UiState>(
                value: value,
                child: Text(value.name),
              );
            }).toList(),
          ),
          const SizedBox(width: 16),
        ],
      ),
      body: buildCatalogBody(_currentState),
    );
  }
}
