import 'package:firebase_implementation/features/home%20page/signup/bloc/signup_bloc.dart';
import 'package:firebase_implementation/features/home%20page/signup/bloc/signup_event.dart';
import 'package:firebase_implementation/features/home%20page/signup/bloc/signup_state.dart';
import 'package:firebase_implementation/routes/routes.dart';
import 'package:firebase_implementation/routes/routes_generator.dart';
import 'package:firebase_implementation/shared_widget/custom_elevated.dart';
import 'package:firebase_implementation/shared_widget/custom_textfieldform.dart';
import 'package:firebase_implementation/utils/helper.dart';
import 'package:firebase_implementation/utils/status_util.dart';
import 'package:firebase_implementation/utils/string_const.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignupPage extends StatelessWidget {
  SignupPage({super.key});
  final _formKey = GlobalKey<FormState>();
  TextEditingController usernameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmpasswordController = TextEditingController();
  TextEditingController emailaddressController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocConsumer<SignupBloc, SignupState>(
        listener: (context, state) {
          if (state.status == StatusUtil.success) {
            displaySnackBar("Successfully logged In", context);
            RouteGenerator.navigateToPage(context, Routes.loginRoutes);
          } else if (state.status == StatusUtil.failure) {
            displaySnackBar("${state.message}", context);
          }
        },
        builder: (context, state) => SafeArea(
          child: Stack(
            children: [
              Ui(context),
              state.status == StatusUtil.loading
                  ? backdropFilter(context)
                  : SizedBox(),
            ],
          ),
        ),
      ),
    );
  }

  Widget Ui(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
    child: SingleChildScrollView(
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 20),
            Text(
              "Create\nyour account",
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 40),
            CustomTextfieldForm(
              controller: usernameController,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              validator: (value) {
                if (value!.isEmpty) {
                  return "Please enter the name";
                }
                return null;
              },
              hintText: "Enter your name",
              prefixIcon: Icon(Icons.person),
              enabledBorder: UnderlineInputBorder(
                borderSide: BorderSide(color: Colors.grey.shade300),
              ),

              focusedBorder: UnderlineInputBorder(
                borderSide: BorderSide(color: Colors.black),
              ),
            ),
            SizedBox(height: 12),
            CustomTextfieldForm(
              controller: emailaddressController,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              validator: (value) {
                if (value!.isEmpty) {
                  return "Please enter your email address";
                }
                return null;
              },
              hintText: "Email address",
              prefixIcon: Icon(Icons.person),
              enabledBorder: UnderlineInputBorder(
                borderSide: BorderSide(color: Colors.grey.shade300),
              ),

              focusedBorder: UnderlineInputBorder(
                borderSide: BorderSide(color: Colors.black),
              ),
            ),
            SizedBox(height: 12),
            CustomTextfieldForm(
              controller: passwordController,
              obscureText: true,
              hintText: "Password",
              prefixIcon: Icon(Icons.lock),
              suffixIcon: Icon(Icons.remove_red_eye_outlined),
              autovalidateMode: AutovalidateMode.onUserInteraction,
              validator: (value) {
                if (value!.isEmpty) {
                  return "Please enter the password";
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
            SizedBox(height: 12),
            CustomTextfieldForm(
              controller: confirmpasswordController,
              obscureText: true,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              validator: (value) {
                if (value!.isEmpty) {
                  return "Please confirm the password";
                }
                return null;
              },
              hintText: "ConfirmPassword",
              prefixIcon: Icon(Icons.lock),
              suffixIcon: Icon(Icons.remove_red_eye_outlined),
              enabledBorder: UnderlineInputBorder(
                borderSide: BorderSide(color: Colors.grey.shade300),
              ),

              focusedBorder: UnderlineInputBorder(
                borderSide: BorderSide(color: Colors.black),
              ),
            ),
            SizedBox(height: 15),
            Center(
              child: CustomElevated(
                side: BorderSide(color: Colors.white),
                borderRadius: 50,
                width: 125,
                height: 55,
                backgroundColor: Colors.black,
                foregroundColor: Colors.white,
                child: Text(
                  signupStr,
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    context.read<SignupBloc>().add(
                      SignupButtonEvent(
                        username: usernameController.text,
                        password: passwordController.text,
                        confirmPassword: confirmpasswordController.text,
                        emailAddress: emailaddressController.text,
                      ),
                    );
                  }
                },
              ),
            ),
            SizedBox(height: 30),

            Center(
              child: Text(
                " Or sign up with",
                style: TextStyle(fontSize: 17, color: Colors.grey.shade700),
              ),
            ),
            SizedBox(height: 25),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircleAvatar(
                  radius: 25,
                  backgroundImage: AssetImage("assets/images/google.jpg"),
                ),
                SizedBox(width: 10),
                CircleAvatar(
                  backgroundImage: AssetImage("assets/images/apple.png"),
                  radius: 25,
                ),
                SizedBox(width: 10),
                CircleAvatar(
                  backgroundImage: AssetImage("assets/images/facebook.jpg"),
                  radius: 25,
                ),
              ],
            ),
          ],
        ),
      ),
    ),
  );
}
