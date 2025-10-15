import 'package:flutter/material.dart';

class FavoritList extends StatelessWidget {
  final List<Map<String, String>> favoriteItems;

  const FavoritList({super.key, required this.favoriteItems});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Favorite List"),
        backgroundColor: Colors.amber,
        foregroundColor: Colors.white,
      ),
      body: favoriteItems.isEmpty
          ? const Center(
        child: Text(
          "No favorite items yet!",
          style: TextStyle(fontSize: 18, color: Colors.black54),
        ),
      )
          : ListView.builder(
        itemCount: favoriteItems.length,
        itemBuilder: (context, index) {
          final item = favoriteItems[index];
          return ListTile(
            leading: Image.asset(
              item['image']!,
              width: 50,
              height: 50,
              fit: BoxFit.cover,
            ),
            title: Text(item['title']!),
            subtitle: Text(item['price']!),
          );
        },
      ),
    );
  }
}
