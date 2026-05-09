import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shose_store/presentation/constants/app_color.dart';
import 'package:shose_store/presentation/extension/sized_box_extension.dart';
import 'package:shose_store/presentation/helpers/navigator_helper.dart';
import 'package:shose_store/presentation/screens/register_screen.dart';
import 'package:shose_store/presentation/widgets/bottom_navigat_bar.dart';
import 'package:shose_store/presentation/widgets/custom_elevated_button.dart';
import 'package:shose_store/presentation/widgets/text_input_field.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  late TextEditingController emailEditingController;
  late TextEditingController passwordEditingController;
  late TapGestureRecognizer _registerTapRecognizer;

  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    emailEditingController = TextEditingController();
    passwordEditingController = TextEditingController();
    _registerTapRecognizer = TapGestureRecognizer()
      ..onTap = () {
        NavigatorHelper.jump(context, screen: const RegisterScreen());
      };
  }

  @override
  void dispose() {
    emailEditingController.dispose();
    passwordEditingController.dispose();
    _registerTapRecognizer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: REdgeInsetsDirectional.only(start: 24.w, end: 24.w, top: 59.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Login to your account",
              style: TextStyle(fontSize: 32.sp, fontWeight: FontWeight.w600),
            ),
            Text(
              "It’s great to see you again.",
              style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w400),
            ),
            16.height,
            TextInputField(
              controller: emailEditingController,
              label: "Email Address",
              hintText: "Enter your email address",
              inputType: TextInputType.emailAddress,
              inputAction: TextInputAction.next,
            ),
            8.height,
            TextInputField(
              controller: passwordEditingController,
              label: "Password",
              hintText: "Enter your password",
              inputType: TextInputType.text,
              inputAction: TextInputAction.done,
              obscure: true,
            ),
            32.height,
            Center(
              child: CustomElevatedButton(
                buttonName: "Login",
                onPressed: () {
                  NavigatorHelper.jump(context, screen: const BottomNavigateBar());
                },
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsetsDirectional.only(bottom: 24.h),
        child: RichText(
          textAlign: TextAlign.center,
          text: TextSpan(
            style: TextStyle(
              fontWeight: FontWeight.w500,
              fontSize: 16.sp,
              color: Colors.black,
              height: 1.0,
              letterSpacing: -0.02 * 16,
            ),
            children: [
              const TextSpan(text: "Don't have an account? "),
              TextSpan(
                text: "Join",
                recognizer: _registerTapRecognizer,
                style: const TextStyle(
                  height: 1.4,
                  letterSpacing: 0,
                  color: AppColor.primaryColor,
                  decoration: TextDecoration.underline,
                  decorationStyle: TextDecorationStyle.solid,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
