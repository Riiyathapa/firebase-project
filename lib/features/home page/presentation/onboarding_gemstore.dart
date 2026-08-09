import 'package:firebase_implementation/routes/routes.dart';
import 'package:firebase_implementation/routes/routes_generator.dart';
import 'package:firebase_implementation/shared_widget/custom_elevated.dart';
import 'package:flutter/material.dart';

class OnboardingGemstore extends StatelessWidget {
  const OnboardingGemstore({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            SizedBox(
              height: MediaQuery.of(context).size.height,
              width: MediaQuery.of(context).size.width,
              child: Image.asset(
                fit: BoxFit.cover,
                "assets/images/onboarding_gems.png",
              ),
            ),
            Container(color: Colors.black.withOpacity(0.3)),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text(
                    textAlign: TextAlign.center,
                    "Welcome to GemStore!",
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    "The home for fashioninsta",
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 50),
                  Center(
                    child: CustomElevated(
                      side: BorderSide(color: Colors.white),
                      borderRadius: 50,
                      width: 220,
                      backgroundColor: Colors.white.withOpacity(0.4),
                      foregroundColor: Colors.white,
                      child: Text(
                        "Get Started",
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      onPressed: () {
                        RouteGenerator.navigateToPage(
                          context,
                          Routes.getstartedRoutes,
                        );
                      },
                    ),
                  ),
                  SizedBox(height: 50),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
