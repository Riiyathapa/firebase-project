import 'package:firebase_implementation/features/home%20page/presentation/add_products.dart';
import 'package:firebase_implementation/features/home%20page/presentation/home_page.dart';
import 'package:firebase_implementation/features/home%20page/presentation/myorders.dart';
import 'package:firebase_implementation/features/home%20page/presentation/profile.dart';
import 'package:firebase_implementation/features/home%20page/presentation/search_page.dart';
import 'package:flutter/material.dart';

class BottomNav extends StatefulWidget {
  const BottomNav({super.key});

  @override
  State<BottomNav> createState() => _BottomNavState();
}

class _BottomNavState extends State<BottomNav> {
  int index = 0;
  List<Widget> widgetList = [
    HomePage(),
    SearchPage(),
    Myorders(),
    Profile(),
    AddProducts(),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: widgetList[index],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: index,
        selectedItemColor: Colors.red,
        unselectedItemColor: Colors.grey,
        onTap: (value) {
          setState(() {
            index = value;
          });
        },
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home)),
          BottomNavigationBarItem(icon: Icon(Icons.search)),
           BottomNavigationBarItem(icon: Icon(Icons.shopping_bag_outlined)),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline_outlined)),
          BottomNavigationBarItem(icon: Icon(Icons.add_shopping_cart_sharp)),
        ],
      ),
    );
  }
}
