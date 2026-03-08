import 'package:get/get.dart';
import 'package:musium/core/routes/routenames.dart';

class SigninViewmodel extends GetxController {

  void moveToLogin() {
    Get.toNamed(AppRoutes.login);
  }

  void signInWithGoogle() {
    // TODO: Google authentication logic
  }

  void signInWithFacebook() {
    // TODO: Facebook authentication logic
  }

  void signInWithApple() {
    // TODO: Apple authentication logic
  }

  void moveToSignup() {
   // Get.toNamed(AppRoutes.signup);
  }
}