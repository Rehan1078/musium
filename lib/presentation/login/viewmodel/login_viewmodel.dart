import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:musium/core/routes/routenames.dart';

class LoginViewmodel extends GetxController {

  /// Controllers
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  /// Form key
  final formKey = GlobalKey<FormState>();

  /// State
  var obscurePassword = true.obs;
  var rememberMe = false.obs;

  /// Toggle password visibility
  void togglePasswordVisibility() {
    obscurePassword.value = !obscurePassword.value;
  }

  /// Toggle remember me
  void toggleRememberMe(bool? value) {
    rememberMe.value = value ?? false;
  }

  /// Login action
  void login() {
    // if (formKey.currentState!.validate()) {
    //
    //   String email = emailController.text.trim();
    //   String password = passwordController.text.trim();
    //
    //   // TODO: API / Firebase login
    //   print("Email: $email");
    //   print("Password: $password");
    //
    // }
    Get.toNamed(AppRoutes.appnav);
  }

  /// Navigation
  void moveToSignup() {
    //Get.toNamed(AppRoutes.signup);
    Get.snackbar(
      "Navigation",
      "Move to signup",
    );
  }

  void forgotPassword() {
    //Get.toNamed(AppRoutes.forgotPassword);
  }

  /// Social login
  void signInWithGoogle() {}

  void signInWithFacebook() {}

  void signInWithApple() {}

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}