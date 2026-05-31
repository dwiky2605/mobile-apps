import 'package:flutter/material.dart';

class HalamanHome extends StatelessWidget {
  const HalamanHome({super.key});

  @override
  Widget build(BuildContext context) {
    final listMenu = [
      'Menu Utama 1', 'Menu Utama 2', 'Menu Utama 3', 'Menu Utama 4', 'Menu Utama 5',
      'Menu Utama 6', 'Menu Utama 7', 'Menu Utama 8', 'Menu Utama 9', 'Menu Utama 10'
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(10),
        itemCount: listMenu.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.symmetric(vertical: 6),
            child: ListTile(
              leading: const Icon(Icons.grid_view, color: Colors.blue),
              title: Text(listMenu[index]),
              subtitle: Text('Ini deskripsi untuk ${listMenu[index]}'),
              trailing: const Icon(Icons.chevron_right),
            ),
          );
        },
      ),
    );
  }
}