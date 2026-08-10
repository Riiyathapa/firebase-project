import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_implementation/features/home%20page/presentation/home_page.dart';
import 'package:firebase_implementation/features/home%20page/presentation/myorders.dart';
import 'package:firebase_implementation/features/home%20page/presentation/settings.dart';
import 'package:firebase_implementation/features/home%20page/presentation/search_page.dart';
import 'package:flutter/material.dart';

class BottomNav extends StatefulWidget {
  const BottomNav({super.key});

  @override
  State<BottomNav> createState() => _BottomNavState();
}

class _BottomNavState extends State<BottomNav> {
  int index = 0;

  final List<Widget> widgetList = [
    HomePage(),
    SearchPage(),
    Myorders(),
    Setting(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: widgetList[index],

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: index,

        type: BottomNavigationBarType.fixed,

        selectedItemColor: Colors.red,
        unselectedItemColor: Colors.grey,

        // Hide labels
        showSelectedLabels: false,
        showUnselectedLabels: false,

        onTap: (value) {
          setState(() {
            index = value;
          });
        },

        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: "Search"),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_bag_outlined),
            label: "Orders",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: "Setting"),
        ],
      ),
    );
  }
}
