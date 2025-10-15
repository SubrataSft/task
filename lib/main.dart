import 'package:flutter/material.dart';

import 'order_list.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Map<String, String>> favoriteItems = [];

  void addToFavorite(String title, String imagePath, String price) {
    setState(() {
      favoriteItems.add({'title': title, 'image': imagePath, 'price': price});
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildComboCard(
                    "Honey lime combo",
                    "assets/image/honey.png",
                    "\$2000",
                    true,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildComboCard(
    String title,
    String imagePath,
    String price,
    bool isFavorite,
  ) {
    return Container(
      height: 183,
      width: 152,
      decoration: BoxDecoration(
        color: Colors.grey.shade300,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.white54, offset: Offset(2, 2))],
      ),
      child: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: 42.0),
            child: Center(
              child: Image.asset(
                imagePath,
                width: 100,
                height: 100,
                fit: BoxFit.contain,
              ),
            ),
          ),
          Positioned(
            top: 10,
            right: 10,
            child: InkWell(
              onTap: () {
                addToFavorite(title, imagePath, price);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        FavoritList(favoriteItems: favoriteItems),
                  ),
                );
              },
              child: Icon(
                isFavorite ? Icons.favorite_border : Icons.favorite_border,
                color: Colors.amber,
                size: 24,
              ),
            ),
          ),
          Positioned(
            top: 120,
            left: 10,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Row(
                  children: [
                    Text(
                      price,
                      style: TextStyle(color: Colors.amber, fontSize: 20),
                    ),
                    SizedBox(width: 8),
                    Icon(Icons.add, color: Colors.amber, size: 22),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
