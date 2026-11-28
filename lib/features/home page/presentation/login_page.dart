import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_implementation/features/home%20page/login/bloc/login_bloc.dart';
import 'package:firebase_implementation/features/home%20page/login/bloc/login_event.dart';
import 'package:firebase_implementation/features/home%20page/login/bloc/login_state.dart';
import 'package:firebase_implementation/features/home%20page/presentation/forgot_password.dart';
import 'package:firebase_implementation/routes/routes.dart';
import 'package:firebase_implementation/routes/routes_generator.dart';
import 'package:firebase_implementation/utils/helper.dart';
import 'package:firebase_implementation/utils/status_util.dart';
import 'package:flutter/material.dart';
import 'package:firebase_implementation/shared_widget/custom_elevated.dart';
import 'package:firebase_implementation/shared_widget/custom_textfieldform.dart';
import 'package:firebase_implementation/utils/string_const.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_sign_in/google_sign_in.dart';

class LoginPage extends StatelessWidget {
  LoginPage({super.key});

  final _formKey = GlobalKey<FormState>();

  final TextEditingController passwordController =
      TextEditingController();

  final TextEditingController emailaddressController =
      TextEditingController();

  Future<User?> signInWithGoogle() async {
    try {
      final GoogleSignIn googleSignIn = GoogleSignIn.instance;

      await googleSignIn.initialize();

      final GoogleSignInAccount googleUser =
          await googleSignIn.authenticate();

      final GoogleSignInAuthentication googleAuth =
          googleUser.authentication;

      final credential = GoogleAuthProvider.credential(
        idToken: googleAuth.idToken,
      );

      final UserCredential userCredential =
          await FirebaseAuth.instance.signInWithCredential(credential);

      return userCredential.user;
    } on GoogleSignInException catch (e) {
      debugPrint('Google Sign-In Error: ${e.code}');
      debugPrint('Description: ${e.description}');
      return null;
    } on FirebaseAuthException catch (e) {
      debugPrint('Firebase Auth Error: ${e.code}');
      debugPrint('Message: ${e.message}');
      return null;
    } catch (e) {
      debugPrint('Error: $e');
      return null;
    }
  }

  Future<void> forgotPassword(BuildContext context) async {
    final email = emailaddressController.text.trim();

    if (email.isEmpty) {
      displaySnackBar(
        "Please enter your email address first",
        context,
      );
      return;
    }

    try {
      await FirebaseAuth.instance.sendPasswordResetEmail(
        email: email,
      );

      displaySnackBar(
        "Password reset link sent to your email",
        context,
      );
    } on FirebaseAuthException catch (e) {
      displaySnackBar(
        e.message ?? "Something went wrong",
        context,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: BlocConsumer<LoginBloc, LoginState>(
          listener: (context, state) {
            if (state.status == StatusUtil.success) {
              displaySnackBar(
                "Successfully Logged In",
                context,
              );

              RouteGenerator.navigateToPageWithoutStack(
                context,
                Routes.buttonNavigationRoutes,
              );
            } else if (state.status == StatusUtil.failure) {
              displaySnackBar(
                state.message ?? "Login failed",
                context,
              );
            }
          },
          builder: (context, state) {
            return Stack(
              children: [
                Ui(context),
                state.status == StatusUtil.loading
                    ? backdropFilter(context)
                    : const SizedBox(),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget Ui(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 20,
        vertical: 20,
      ),
      child: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),

              const Text(
                "Log into\nyour account",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 50),

              CustomTextfieldForm(
                controller: emailaddressController,
                autovalidateMode:
                    AutovalidateMode.onUserInteraction,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Please enter your email address";
                  }
                  return null;
                },
                hintText: "Email address",
                prefixIcon: const Icon(Icons.person),
                enabledBorder: UnderlineInputBorder(
                  borderSide: BorderSide(
                    color: Colors.grey.shade300,
                  ),
                ),
                focusedBorder: const UnderlineInputBorder(
                  borderSide: BorderSide(color: Colors.black),
                ),
              ),

              const SizedBox(height: 12),

              CustomTextfieldForm(
                controller: passwordController,
                obscureText: true,
                hintText: "Password",
                prefixIcon: const Icon(Icons.lock),
                suffixIcon: const Icon(
                  Icons.remove_red_eye_outlined,
                ),
                autovalidateMode:
                    AutovalidateMode.onUserInteraction,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Please enter the password";
                  }
                  return null;
                },
                enabledBorder: UnderlineInputBorder(
                  borderSide: BorderSide(
                    color: Colors.grey.shade300,
                  ),
                ),
                focusedBorder: const UnderlineInputBorder(
                  borderSide: BorderSide(color: Colors.black),
                ),
              ),

              const SizedBox(height: 15),

              Row(
                children: [
                  const Spacer(),
                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Forgotpassword(),
                        ),
                      );
                    },
                    child: Text(
                      "Forgot password?",
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: Colors.grey.shade500,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 30),

              Center(
                child: CustomElevated(
                  side: const BorderSide(color: Colors.white),
                  borderRadius: 50,
                  width: 125,
                  height: 55,
                  backgroundColor: Colors.black,
                  foregroundColor: Colors.white,
                  child: Text(
                    loginStr,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      context.read<LoginBloc>().add(
                            LoginButtonEvent(
                              password: passwordController.text,
                              emailAddress:
                                  emailaddressController.text,
                            ),
                          );
                    }
                  },
                ),
              ),

              const SizedBox(height: 30),

              Center(
                child: Text(
                  "Or login with",
                  style: TextStyle(
                    fontSize: 17,
                    color: Colors.grey.shade700,
                  ),
                ),
              ),

              const SizedBox(height: 25),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  InkWell(
                    onTap: () async {
                      final user = await signInWithGoogle();

                      if (!context.mounted) return;

                      if (user != null) {
                        displaySnackBar(
                          "Successfully logged in with Google",
                          context,
                        );

                        RouteGenerator.navigateToPageWithoutStack(
                          context,
                          Routes.buttonNavigationRoutes,
                        );
                      } else {
                        displaySnackBar(
                          "Google Sign-In failed. Please try again.",
                          context,
                        );
                      }
                    },
                    child: const CircleAvatar(
                      radius: 26,
                      backgroundImage:
                          AssetImage("assets/images/google.jpg"),
                    ),
                  ),

                  const SizedBox(width: 10),

                  const CircleAvatar(
                    backgroundImage:
                        AssetImage("assets/images/apple.png"),
                    radius: 25,
                  ),

                  const SizedBox(width: 10),

                  const CircleAvatar(
                    backgroundImage:
                        AssetImage("assets/images/facebook.jpg"),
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
}