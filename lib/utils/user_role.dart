import 'package:firebase_auth/firebase_auth.dart';

class UserRole {
  static const String adminEmail = "riyathapa599@gmail.com";

  static bool get isAdmin {
    final user = FirebaseAuth.instance.currentUser;

    return user?.email?.toLowerCase() ==
        adminEmail.toLowerCase();
  }

  static bool get isCustomer => !isAdmin;
}