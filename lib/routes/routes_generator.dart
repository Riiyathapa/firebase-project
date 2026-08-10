import 'package:firebase_implementation/features/home%20page/add_products/add_products_page.dart';
import 'package:firebase_implementation/features/home%20page/presentation/button_nav.dart';
import 'package:firebase_implementation/features/home%20page/presentation/discover_page.dart';
import 'package:firebase_implementation/features/home%20page/presentation/home_page.dart';
import 'package:firebase_implementation/features/home%20page/presentation/login_page.dart';
import 'package:firebase_implementation/features/home%20page/presentation/settings.dart';
import 'package:firebase_implementation/features/home%20page/presentation/signup_page.dart';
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
      case Routes.getstartedRoutes:
        return MaterialPageRoute(builder: (_) => DiscoverPage());
      case Routes.loginRoutes:
        return MaterialPageRoute(builder: (_) => LoginPage());
      case Routes.signupRoutes:
        return MaterialPageRoute(builder: (_) => SignupPage());
      case Routes.homepageRoutes:
        return MaterialPageRoute(builder: (_) => HomePage());
      case Routes.buttonNavigationRoutes:
        return MaterialPageRoute(builder: (_) => BottomNav());
      case Routes.addproductRoutes:
        return MaterialPageRoute(builder: (_) => AddProductPage());
         case Routes.settingRoutes:
        return MaterialPageRoute(builder: (_) => Setting());

      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(child: Text('No route defined for ${settings.name}')),
          ),
        );
    }
  }
}
