import 'package:flutter/material.dart';

class HalamanMovie extends StatelessWidget {
  const HalamanMovie({super.key});

  @override
  Widget build(BuildContext context) {
    final listMovie = [
      {'judul': 'Movie Horizon A', 'genre': 'Action / Sci-Fi'},
      {'judul': 'The Midnight Code', 'genre': 'Thriller / Mystery'},
      {'judul': 'Flutter Quest 2', 'genre': 'Adventure'},
      {'judul': 'Chasing Shadows', 'genre': 'Drama / Crime'},
      {'judul': 'Cyberpunk 2026', 'genre': 'Sci-Fi / Action'},
      {'judul': 'Lost in Surabaya', 'genre': 'Romance / Comedy'},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Movie List'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: listMovie.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
          childAspectRatio: 0.8,
        ),
        itemBuilder: (context, index) {
          return Card(
            elevation: 3,
            clipBehavior: Clip.antiAlias,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Container(
                    color: Colors.grey.shade300,
                    width: double.infinity,
                    child: const Icon(Icons.movie_creation_outlined, size: 40, color: Colors.grey),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        listMovie[index]['judul']!,
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        listMovie[index]['genre']!,
                        style: const TextStyle(color: Colors.grey, fontSize: 12),
                      ),
                    ],
                  ),
                )
              ],
            ),
          );
        },
      ),
    );
  }
}