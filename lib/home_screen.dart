import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              context.go('/settings');
            },
          ),
        ],
      ),
      body: ListView(
        children: [
          ListTile(
            title: const Text('Live TV'),
            onTap: () {
              context.go('/home/category/Live TV');
            },
          ),
          ListTile(
            title: const Text('Movies'),
            onTap: () {
              context.go('/home/category/Movies');
            },
          ),
          ListTile(
            title: const Text('Series'),
            onTap: () {
              context.go('/home/category/Series');
            },
          ),
        ],
      ),
    );
  }
}
