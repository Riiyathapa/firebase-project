
import 'package:firebase_implementation/features/home%20page/presentation/home_page.dart';
import 'package:firebase_implementation/features/home%20page/presentation/logbook.dart';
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
    LogBook(),
    Assignment(),
    Attendance(),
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
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(
            icon: Icon(Icons.menu_open),
            label: "Logbook",
          ),
           BottomNavigationBarItem(
            icon: Icon(Icons.assignment_ind_sharp),
            label: "Assignment",
          ),
        BottomNavigationBarItem(
            icon: Icon(Icons.note_alt_sharp),
            label: "Attendance",
          ),
        
        ],
      ),
    );
  }
}
