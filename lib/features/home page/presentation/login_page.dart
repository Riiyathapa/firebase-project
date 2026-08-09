import 'package:firebase_implementation/features/home%20page/login/bloc/login_bloc.dart';
import 'package:firebase_implementation/features/home%20page/login/bloc/login_event.dart';
import 'package:firebase_implementation/features/home%20page/login/bloc/login_state.dart';
import 'package:firebase_implementation/routes/routes.dart';
import 'package:firebase_implementation/routes/routes_generator.dart';
import 'package:firebase_implementation/utils/helper.dart';
import 'package:firebase_implementation/utils/status_util.dart';
import 'package:flutter/material.dart';
import 'package:firebase_implementation/shared_widget/custom_elevated.dart';
import 'package:firebase_implementation/shared_widget/custom_textfieldform.dart';
import 'package:firebase_implementation/utils/string_const.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginPage extends StatelessWidget {
  LoginPage({super.key});

  final _formKey = GlobalKey<FormState>();

  TextEditingController passwordController = TextEditingController();
  TextEditingController emailaddressController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: BlocConsumer<LoginBloc, LoginState>(
          listener: (context, state) {
            if (state.status == StatusUtil.success) {
              displaySnackBar("Sucessfully Logged In ", context);
              RouteGenerator.navigateToPageWithoutStack(
                context,
                Routes.buttonNavigationRoutes,
              );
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
      ),
    );
  }

  Widget Ui(BuildContext context) => Padding(
    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
    child: SingleChildScrollView(
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 20),

            Text(
              "Log into\nyour account",
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),

            SizedBox(height: 50),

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
            SizedBox(height: 15),

            Row(
              children: [
                Spacer(),
                Text(
                  " Forgot password?",
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: Colors.grey.shade500,
                  ),
                ),
              ],
            ),
            SizedBox(height: 30),

            Center(
              child: CustomElevated(
                side: BorderSide(color: Colors.white),
                borderRadius: 50,
                width: 125,
                height: 55,
                backgroundColor: Colors.black,
                foregroundColor: Colors.white,
                child: Text(
                  loginStr,
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    context.read<LoginBloc>().add(
                      LoginButtonEvent(
                        password: passwordController.text,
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
                " Or login with",
                style: TextStyle(fontSize: 17, color: Colors.grey.shade700),
              ),
            ),
            SizedBox(height: 25),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircleAvatar(
                  radius: 26,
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
