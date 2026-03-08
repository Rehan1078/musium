import 'dart:async';
import 'package:get/get.dart';
import 'package:musium/core/routes/routenames.dart';

class OnboardingViewmodel {
  static void moveToSign() {
    Get.offNamed(AppRoutes.signin);
  }
}
