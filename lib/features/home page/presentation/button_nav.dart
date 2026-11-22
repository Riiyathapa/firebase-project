import 'package:animations/animations.dart';
import 'package:firebase_implementation/features/home%20page/cart/presentation/cart_page.dart';
import 'package:firebase_implementation/features/home%20page/presentation/home_page.dart';
import 'package:firebase_implementation/features/home%20page/presentation/myorders.dart';
import 'package:firebase_implementation/features/home%20page/presentation/settings.dart';
import 'package:firebase_implementation/features/search/presentation/search_page.dart';
import 'package:flutter/material.dart';

class BottomNav extends StatefulWidget {
  final int selectedIndex;

  const BottomNav({super.key, this.selectedIndex = 0});

  @override
  State<BottomNav> createState() => _BottomNavState();
}

class _BottomNavState extends State<BottomNav> {
  late int index;

  final List<Widget> widgetList = [
    HomePage(),
    SearchPage(),
    CartPage(),
    Myorders(),
    Setting(),
  ];

  @override
  void initState() {
    super.initState();
    index = widget.selectedIndex;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageTransitionSwitcher(
        duration: const Duration(milliseconds: 600),
        transitionBuilder: (child, primaryAnimation, secondaryAnimation) {
          return SharedAxisTransition(
            animation: primaryAnimation,
            secondaryAnimation: secondaryAnimation,
            transitionType: SharedAxisTransitionType.scaled,
            child: child,
          );
        },
        child: KeyedSubtree(key: ValueKey(index), child: widgetList[index]),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: index,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.red,
        unselectedItemColor: Colors.grey,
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
            icon: Icon(Icons.shopping_cart_outlined),
            label: "Cart",
          ),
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
