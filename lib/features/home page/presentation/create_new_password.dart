import 'package:firebase_implementation/shared_widget/custom_elevated.dart';
import 'package:firebase_implementation/shared_widget/custom_textfieldform.dart';
import 'package:flutter/material.dart';

class CreateNewPasswordPage extends StatelessWidget {
  CreateNewPasswordPage({super.key});

  String? newPassword;
  String? confirmPassword;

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
              // Back button
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.grey.shade200),
                ),
                child: IconButton(
                  padding: EdgeInsets.zero,
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  icon: Icon(Icons.arrow_back_ios_new, size: 16),
                ),
              ),
              SizedBox(height: 35),
              Text("Create new password", style: TextStyle(fontSize: 30)),
              SizedBox(height: 12),
              Text(
                "Your new password must be different\n"
                "from previously used password",
                style: TextStyle(
                  fontSize: 16,
                  height: 1.5,
                  color: Colors.grey.shade600,
                ),
              ),
              SizedBox(height: 55),
              CustomTextfieldForm(
                hintText: "New Password",
                obscureText: true,
                onChanged: (value) {
                  newPassword = value;
                },
                enabledBorder: UnderlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey.shade300),
                ),
                focusedBorder: UnderlineInputBorder(
                  borderSide: BorderSide(color: Colors.black),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Please enter a new password";
                  }
                  return null;
                },
              ),
              SizedBox(height: 12),
              CustomTextfieldForm(
                hintText: "Confirm Password",
                obscureText: true,
                onChanged: (value) {
                  confirmPassword = value;
                },
                enabledBorder: UnderlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey.shade300),
                ),
                focusedBorder: UnderlineInputBorder(
                  borderSide: BorderSide(color: Colors.black),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Please confirm your password";
                  }

                  if (value != newPassword) {
                    return "Passwords do not match";
                  }

                  return null;
                },
              ),
              SizedBox(height: 70),
              Center(
                child: CustomElevated(
                  width: 115,
                  height: 42,
                  borderRadius: 30,
                  backgroundColor: Colors.grey.shade400,
                  foregroundColor: Colors.white,
                  side: BorderSide.none,
                  onPressed: () {},
                  child: const Text(
                    "Confirm",
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
