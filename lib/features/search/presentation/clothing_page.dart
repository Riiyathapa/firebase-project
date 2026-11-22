import 'package:flutter/material.dart';

class ClothingPage extends StatelessWidget {
  ClothingPage({super.key});

  final List<Map<String, String>> clothing = [
    {'name': 'Jacket', 'items': '128 Items'},
    {'name': 'Skirts', 'items': '40 Items'},
    {'name': 'Dresses', 'items': '36 Items'},
    {'name': 'Sweaters', 'items': '24 Items'},
    {'name': 'Jeans', 'items': '14 Items'},
    {'name': 'T-Shirts', 'items': '12 Items'},
    {'name': 'Pants', 'items': '9 Items'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'CLOTHING',
          style: TextStyle(
            color: Colors.black,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        itemCount: clothing.length,
        itemBuilder: (context, index) {
          return ListTile(
            contentPadding: const EdgeInsets.symmetric(
              vertical: 5,
              horizontal: 4,
            ),
            title: Text(
              clothing[index]['name']!,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  clothing[index]['items']!,
                  style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
                ),
                const SizedBox(width: 8),
                const Icon(
                  Icons.arrow_forward_ios,
                  size: 14,
                  color: Colors.grey,
                ),
              ],
            ),
            onTap: () {
              // We can add individual category navigation later.
            },
          );
        },
      ),
    );
  }
}
