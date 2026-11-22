import 'package:firebase_implementation/shared_widget/custom_elevated.dart';
import 'package:flutter/material.dart';

class DiscoverPage extends StatelessWidget {
  final VoidCallback onNext;
  const DiscoverPage({super.key, required this.onNext});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            Container(color: Colors.white),
            Align(
              alignment: Alignment.bottomCenter,
              child: Container(
                height: MediaQuery.of(context).size.height * 0.43,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Color(0xFF4A474C), // Dark gray
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Center(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    SizedBox(height: 60),
                    Text(
                      textAlign: TextAlign.center,
                      "Discover something new",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(
                      textAlign: TextAlign.center,
                      "Special new arrivals just for you",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    SizedBox(height: 30),
                    Container(
                      height: 368,
                      width: 261,
                      decoration: BoxDecoration(
                        color: Color(0xFFE7E8E9),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Stack(
                        children: [
                          Positioned(
                            top: 19,
                            left: 21,
                            child: SizedBox(
                              width: 217,
                              height: 349,
                              child: Image.asset(
                                "assets/images/discover_model.png",
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 60),
                    CustomElevated(
                      side: BorderSide(color: Colors.white),
                      borderRadius: 50,
                      width: 220,
                      backgroundColor: Colors.white.withOpacity(0.4),
                      foregroundColor: Colors.white,
                      child: Text(
                        "Shopping now",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      onPressed: onNext,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
