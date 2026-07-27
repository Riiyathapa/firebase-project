import 'package:firebase_implementation/features/home%20page/login/bloc/login_bloc.dart';
import 'package:firebase_implementation/features/home%20page/login/bloc/login_event.dart';
import 'package:firebase_implementation/features/home%20page/login/bloc/login_state.dart';
import 'package:firebase_implementation/features/home%20page/presentation/no_internet_page.dart';
import 'package:firebase_implementation/routes/routes.dart';
import 'package:firebase_implementation/routes/routes_generator.dart';
import 'package:firebase_implementation/shared_widget/custom_elevated.dart';
import 'package:firebase_implementation/shared_widget/custom_textfieldform.dart';
import 'package:firebase_implementation/utils/helper.dart';
import 'package:firebase_implementation/utils/status_util.dart';
import 'package:firebase_implementation/utils/string_const.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginPage extends StatelessWidget {
  final _formKey = GlobalKey<FormState>();
  LoginPage({super.key});
  TextEditingController usernameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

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
              displaySnackBar("${state.errorMessage}", context);
            }
          },
          builder: (context, state) {
            if (state.status == StatusUtil.noInternet) {
              return NoInternetPage(
                onPressed: () {
                  _sendValue(context);
                },
              );
            }
            return Stack(
              children: [
                Ui(context),
                state.status == StatusUtil.loading
                    ? backdropFilter(context)
                    : SizedBox(),
              ],
            );
          },
        ),
      ),
    );
  }

  void _submit(BuildContext context) {
    if (_formKey.currentState!.validate()) {
      _sendValue(context);
    }
  }

  void _sendValue(BuildContext context) {
    context.read<LoginBloc>().add(
      LoginButtonEvent(
        username: usernameController.text,
        password: passwordController.text,
      ),
    );
  }

  Widget Ui(BuildContext context) => Padding(
    padding: const EdgeInsets.all(8.0),
    child: SingleChildScrollView(
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              loginStr,
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 14),
            Text("Please enter the details to login..."),
            SizedBox(height: 14),

            CustomTextfieldForm(
              controller: usernameController,
              labelText: usernameStr,
              suffixIcon: Icon(Icons.person_2_outlined),
              autovalidateMode: AutovalidateMode.onUserInteraction,
              validator: (value) {
                if (value!.isEmpty) {
                  return usernameVerificationStr;
                }
                return null;
              },
            ),
            SizedBox(height: 12),

            BlocBuilder<LoginBloc, LoginState>(
              builder: (context, state) => CustomTextfieldForm(
                controller: passwordController,
                obscureText: state.showPassword == true ? false : true,
                autovalidateMode: AutovalidateMode.onUserInteraction,
                validator: (value) {
                  if (value!.isEmpty) {
                    return passwordValidationStr;
                  }
                  return null;
                },
                labelText: passwordStr,
                suffixIcon: IconButton(
                  onPressed: () {
                    context.read<LoginBloc>().add(PasswordvisibilityEvent());
                  },
                  icon: Icon(
                    state.showPassword
                        ? Icons.visibility
                        : Icons.visibility_off,
                  ),
                ),
              ),
            ),

            SizedBox(height: 12),

            Row(
              children: [
                Spacer(),
                Text(
                  "Forgot password?",
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            SizedBox(height: 16),
            CustomElevated(
              text: loginStr,
              foregroundColor: Colors.white,
              backgroundColor: Colors.red,
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  context.read<LoginBloc>().add(
                    LoginButtonEvent(
                      username: usernameController.text,
                      password: passwordController.text,
                    ),
                  );
                }
              },
            ),

            SizedBox(height: 15),
            Row(
              children: [
                Expanded(child: Divider(color: Colors.grey)),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    "OR",
                    style: TextStyle(fontWeight: FontWeight.w200, fontSize: 14),
                  ),
                ),
                Expanded(child: Divider(color: Colors.grey)),
              ],
            ),
            SizedBox(height: 40),
            Row(
              children: [
                Text(
                  noaccountStr,
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                ),
                Spacer(),
                Text(
                  signupStr,
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                Icon(Icons.arrow_forward_ios),
              ],
            ),
          ],
        ),
      ),
    ),
  );
}
