import 'package:flutter/material.dart';
import 'package:musium/core/theme/colors/app_colors.dart';
import 'package:musium/presentation/onboarding/viewmodel/onboarding_viewmodel.dart';

import '../../../core/theme/text_styles/app_text_styles.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: Stack(
        children: [

          /// Top Image
          Positioned(
            top: 120,
            left: 0,
            right: 0,
            child: Image.asset(
              "assets/images/img_girl.png",
              height: 420,
              fit: BoxFit.cover,
            ),
          ),

          /// Bottom Card
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              height: 360,
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 30),
              decoration: const BoxDecoration(
                color: AppColors.black,
                borderRadius: BorderRadius.vertical(
                  top: Radius.circular(40),
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [

                  /// Text
                  RichText(
                    textAlign: TextAlign.center,
                    text: const TextSpan(
                      style:AppTextStyles.heading,
                      children: [
                        TextSpan(text: "From the "),
                        TextSpan(
                          text: "latest ",
                          style: AppTextStyles.coloredstyle,
                        ),
                        TextSpan(text: "to the "),
                        TextSpan(
                          text: "greatest ",
                          style: AppTextStyles.coloredstyle,
                          ),
                        TextSpan(
                          text:
                          "hits, play your favorite tracks on ",
                        ),
                        TextSpan(
                          text: "musium",
                          style: AppTextStyles.coloredstyle,
                        ),
                        TextSpan(text: " now!"),
                      ],
                    ),
                  ),

                  /// Indicator
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        height: 6,
                        width: 40,
                        decoration: BoxDecoration(
                          color:  AppColors.primary,
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        height: 6,
                        width: 20,
                        decoration: BoxDecoration(
                          color: AppColors.textSecondary,
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ],
                  ),

                  /// Button
                  SizedBox(
                    width: double.infinity,
                    height: 60,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor:  AppColors.primary,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(45),
                        ),
                      ),
                      onPressed: () {
                        OnboardingViewmodel.moveToSign();
                      },
                      child: const Text(
                        "Get Started",
                        style: TextStyle(
                          fontSize: 18,
                          color:  AppColors.textPrimary
                        ),
                      ),
                    ),
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}