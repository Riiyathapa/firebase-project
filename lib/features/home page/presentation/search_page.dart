import 'package:firebase_implementation/routes/routes.dart';
import 'package:firebase_implementation/routes/routes_generator.dart';
import 'package:firebase_implementation/shared_widget/custom_elevated.dart';
import 'package:firebase_implementation/utils/string_const.dart';
import 'package:flutter/material.dart';

class SearchPage extends StatelessWidget {
  const SearchPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(icon: Icon(Icons.menu), onPressed: () {}),
                    Text(
                      discoverStr,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Stack(
                      children: [
                        IconButton(
                          icon: Icon(Icons.notifications_none),
                          onPressed: () {},
                        ),
                        Positioned(
                          right: 10,
                          top: 10,
                          child: Container(
                            width: 8,
                            height: 8,
                            decoration: BoxDecoration(
                              color: Colors.pink,
                              shape: BoxShape.circle,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: CustomElevated(
                      height: 48,
                      backgroundColor: Colors.grey.shade50,
                      foregroundColor: Colors.grey,
                      borderRadius: 18,
                      child: Row(
                        children: [
                          SizedBox(width: 15),
                          Icon(Icons.search, size: 20, color: Colors.grey),
                          SizedBox(width: 10),
                          Text(
                            "Search",
                            style: TextStyle(fontSize: 13, color: Colors.grey),
                          ),
                        ],
                      ),
                      onPressed: () {
                        RouteGenerator.navigateToPage(
                          context,
                          Routes.searchRoutes,
                        );
                      },
                    ),
                  ),
                  SizedBox(width: 10),
                  CustomElevated(
                    width: 48,
                    height: 48,
                    backgroundColor: Colors.grey.shade50,
                    foregroundColor: Colors.grey,
                    borderRadius: 15,
                    padding: EdgeInsets.zero,
                    child: Icon(Icons.tune, size: 20, color: Colors.grey),
                    onPressed: () {},
                  ),
                ],
              ),
              SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}
