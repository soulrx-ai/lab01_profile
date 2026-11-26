import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'About me',
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Lab L1 · 67132357'),
      ),
      body: const Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.person, size: 80),
            SizedBox(height: 16),
            Text('About me', style: TextStyle(fontSize: 24)),
            SizedBox(height: 8),
            Text(
              'เบญจม์ภัทร จารุจินดา',
              style: TextStyle(fontSize: 20),
            ),
          ],
        ),
      ),
    );
  }
}