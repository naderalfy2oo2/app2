import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const ItemsScreen(),
    );
  }
}

class ItemsScreen extends StatelessWidget {
  const ItemsScreen({super.key});

  // بيانات ثابتة (Local Static Data)
  final List<String> items = const [
    'Laptop',
    'Smartphone',
    'Headphones',
    'Smart Watch',
    'Tablet',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Items List'), centerTitle: true),
      body: ListView.builder(
        itemCount: items.length,
        itemBuilder: (context, index) {
          return ListTile(
            leading: const Icon(Icons.label),
            title: Text(items[index]),
          );
        },
      ),
    );
  }
}
