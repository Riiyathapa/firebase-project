import 'package:firebase_implementation/features/home%20page/presentation/bottom_nav.dart';
import 'package:firebase_implementation/features/home%20page/presentation/create_logbook.dart';
import 'package:firebase_implementation/features/home%20page/presentation/home_page.dart';
import 'package:firebase_implementation/features/home%20page/presentation/logbook.dart';
import 'package:firebase_implementation/features/home%20page/presentation/login_page.dart';
import 'package:firebase_implementation/routes/routes.dart';
import 'package:flutter/material.dart';

class RouteGenerator {
  static navigateToPage(
    BuildContext context,
    String route, {
    dynamic arguments,
  }) {
    Navigator.push(
      context,
      generateRoute(RouteSettings(name: route, arguments: arguments)),
    );
  }

  static navigateToPageWithoutStack(
    BuildContext context,
    String route, {
    dynamic arguments,
  }) {
    Navigator.pushAndRemoveUntil(
      context,
      generateRoute(RouteSettings(name: route, arguments: arguments)),
      (route) => false,
    );
  }

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case Routes.loginRoutes:
        return MaterialPageRoute(builder: (_) => LoginPage());
        case Routes.buttonNavigationRoutes:
        return MaterialPageRoute(builder: (_) => BottomNav());
      case Routes.logbookRoutes:
        return MaterialPageRoute(builder: (_) => LogBook());
      case Routes.homepageRoutes:
        return MaterialPageRoute(builder: (_) => HomePage());
      case Routes.createlogbookRoutes:
        return MaterialPageRoute(builder: (_) => CreateLogBookPage());

      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(child: Text('No route defined for ${settings.name}')),
          ),
        );
    }
  }
}
