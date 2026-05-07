import 'package:flutter/material.dart';

class FilterScreen extends StatelessWidget {
  static const String routeName = '/filter';
  const FilterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final categories = ['Todos', 'Camping', 'Fogata', 'Senderismo', 'Retiro'];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Filtrar por Categoría'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: ListView.builder(
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final category = categories[index];
          return ListTile(
            leading: Icon(_getIconForCategory(category)),
            title: Text(category),
            onTap: () {
              // Retorno de información: pasamos el valor al pop
              Navigator.pop(context, category);
            },
          );
        },
      ),
    );
  }

  IconData _getIconForCategory(String category) {
    switch (category) {
      case 'Todos':
        return Icons.all_inclusive;
      case 'Camping':
        return Icons.terrain;
      case 'Fogata':
        return Icons.fireplace;
      case 'Senderismo':
        return Icons.directions_walk;
      case 'Retiro':
        return Icons.self_improvement;
      default:
        return Icons.category;
    }
  }
}
