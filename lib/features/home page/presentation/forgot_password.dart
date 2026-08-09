import 'package:firebase_implementation/shared_widget/custom_textfieldform.dart';
import 'package:flutter/material.dart';

class Forgotpassword extends StatelessWidget {
  Forgotpassword({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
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
                hintText: "Enter your email here",
                prefixIcon: Icon(
                  Icons.mail_outline,
                  color: Colors.grey.shade400,
                  size: 18,
                ),

                enabledBorder: UnderlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey.shade300),
                ),

                focusedBorder: UnderlineInputBorder(
                  borderSide: BorderSide(color: Colors.black),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
