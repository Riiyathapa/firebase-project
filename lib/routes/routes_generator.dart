import 'package:firebase_implementation/features/home%20page/add_products/add_products_page.dart';
import 'package:firebase_implementation/features/home%20page/payment_method/presentation/payment_page.dart';
import 'package:firebase_implementation/features/home%20page/presentation/button_nav.dart';
import 'package:firebase_implementation/features/home%20page/presentation/discover_page.dart';
import 'package:firebase_implementation/features/home%20page/presentation/forgot_password.dart';
import 'package:firebase_implementation/features/home%20page/presentation/home_page.dart';
import 'package:firebase_implementation/features/home%20page/presentation/intro_carousel.dart';
import 'package:firebase_implementation/features/home%20page/presentation/login_page.dart';
import 'package:firebase_implementation/features/home%20page/presentation/notificaton_page.dart';
import 'package:firebase_implementation/features/home%20page/presentation/settings.dart';
import 'package:firebase_implementation/features/home%20page/presentation/signup_page.dart';
import 'package:firebase_implementation/features/search/presentation/search_page.dart';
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
        return MaterialPageRoute(builder: (_) => IntroCarousel());
      case Routes.loginRoutes:
        return MaterialPageRoute(builder: (_) => LoginPage());
      case Routes.signupRoutes:
        return MaterialPageRoute(builder: (_) => SignupPage());
      case Routes.homepageRoutes:
        return MaterialPageRoute(builder: (_) => HomePage());
      case Routes.buttonNavigationRoutes:
       final selectedIndex = settings.arguments as int? ?? 0;
        return MaterialPageRoute(builder: (_) => BottomNav(
          selectedIndex: selectedIndex,
        ));
      case Routes.addproductRoutes:
        return MaterialPageRoute(builder: (_) => AddProductPage());
      case Routes.settingRoutes:
        return MaterialPageRoute(builder: (_) => Setting());
      case Routes.searchRoutes:
        return MaterialPageRoute(builder: (_) => SearchPage());
      case Routes.notificationRoutes:
        return MaterialPageRoute(builder: (_) => NotificatonPage());
      case Routes.forgotpasswordRoutes:
        return MaterialPageRoute(builder: (_) => Forgotpassword());
      case Routes.paymentmethodRoutes:
        final args = settings.arguments as Map<String, dynamic>;
        return MaterialPageRoute(
          builder: (_) => PaymentPage(
            address: args["address"],
            products: args["products"],
            totalAmount: args["totalAmount"],
          ),
        );
      
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(child: Text('No route defined for ${settings.name}')),
          ),
        );
    }
  }
}
