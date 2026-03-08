import 'dart:async';
import 'package:get/get.dart';
import 'package:musium/core/routes/routenames.dart';

class SplashViewmodel {


  static void moveToOnboarding(){
    Timer(const Duration(seconds: 3), () {
      Get.offNamed(AppRoutes.onboarding);
    });
  }


}