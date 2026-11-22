import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_implementation/shared_widget/custom_textfieldform.dart';
import 'package:flutter/material.dart';

class Forgotpassword extends StatelessWidget {
  Forgotpassword({super.key});

  final TextEditingController emailController = TextEditingController();

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  Future<void> resetPassword(BuildContext context) async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    try {
      await FirebaseAuth.instance.sendPasswordResetEmail(
        email: emailController.text.trim(),
      );

      if (!context.mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Password reset email sent! Please check your inbox."),
        ),
      );

      // Do not navigate back immediately.
      // Stay on this page.
    } on FirebaseAuthException catch (e) {
      if (!context.mounted) return;

      print("Firebase Error Code: ${e.code}");
      print("Firebase Error Message: ${e.message}");

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.message ?? "Something went wrong")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                IconButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  icon: Icon(Icons.arrow_back_ios_new, size: 20),
                ),

                SizedBox(height: 20),

                Text(
                  "Forgot password?",
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),

                SizedBox(height: 18),

                Text(
                  "Enter email associated with your account\n"
                  "and we'll send an email with instructions to\n"
                  "reset your password",
                  style: TextStyle(
                    fontSize: 18,
                    height: 1.6,
                    color: Colors.grey.shade600,
                  ),
                ),

                SizedBox(height: 45),

                CustomTextfieldForm(
                  controller: emailController,
                  hintText: "Enter your email here",
                  prefixIcon: Icon(
                    Icons.mail_outline,
                    color: Colors.grey.shade400,
                    size: 18,
                  ),
                  keyboardType: TextInputType.emailAddress,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please enter your email";
                    }

                    if (!value.contains('@') || !value.contains('.')) {
                      return "Please enter a valid email";
                    }

                    return null;
                  },
                  enabledBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: Colors.grey.shade300),
                  ),
                  focusedBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: Colors.black),
                  ),
                ),

                SizedBox(height: 40),

                Center(
                  child: ElevatedButton(
                    onPressed: () {
                      resetPassword(context);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black,
                      foregroundColor: Colors.white,
                      minimumSize: Size(double.infinity, 55),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(50),
                      ),
                    ),
                    child: Text(
                      "Send",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
