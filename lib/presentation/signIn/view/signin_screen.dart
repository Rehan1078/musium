import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:musium/presentation/signIn/viewmodel/signin_viewmodel.dart';
import '../../../core/common/auth/AuthBottomPrompt.dart';
import '../../../core/common/auth/OrDivider.dart';
import '../../../core/common/auth/OutlinedAuthButton.dart';
import '../../../core/common/auth/SocialAuthButton.dart';
import '../../../core/theme/colors/app_colors.dart';
import '../../../core/theme/text_styles/app_text_styles.dart';

class SignInScreen extends StatelessWidget {
  SignInScreen({super.key});

  final SigninViewmodel controller = Get.put(SigninViewmodel());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundDark,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            /// Back Button
            Padding(
              padding: const EdgeInsets.only(left: 8, top: 4),
              child: IconButton(
                icon: const Icon(Icons.arrow_back_ios_new,
                    color: AppColors.textPrimary, size: 20),
                onPressed: () => Get.back(),
              ),
            ),

            /// Logo
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Container(
                height: 200,
                decoration: BoxDecoration(
                  color: AppColors.black,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Center(
                  child: Image.asset(
                    'assets/icons/musium.png',
                    height: 220,
                    width: 220,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 32),

            /// Title
            Center(
              child: Text(
                "Let's get you in",
                style: AppTextStyles.heading.copyWith(
                  fontSize: 35,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),

            const SizedBox(height: 32),

            /// Social Buttons
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                children: [

                  SocialAuthButton(
                    label: 'Continue with Google',
                    icon: Image.asset('assets/icons/google.png'),
                    onTap: controller.signInWithGoogle,
                  ),

                  const SizedBox(height: 12),

                  SocialAuthButton(
                    label: 'Continue with Facebook',
                    icon: Image.asset('assets/icons/facebook.png'),
                    onTap: controller.signInWithFacebook,
                  ),

                  const SizedBox(height: 12),

                  SocialAuthButton(
                    label: 'Continue with Apple',
                    icon: Image.asset('assets/icons/apple.png'),
                    onTap: controller.signInWithApple,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 32),

            /// Divider
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 24),
              child: OrDivider(),
            ),

            const SizedBox(height: 24),

            /// Login with password
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: OutlinedAuthButton(
                label: 'Log in with a password',
                onTap: controller.moveToLogin,
              ),
            ),

            const SizedBox(height: 18),

            /// Bottom Prompt
            Center(
              child: Padding(
                padding: const EdgeInsets.only(bottom: 24),
                child: AuthBottomPrompt(
                  promptText: "Don't have an account?",
                  actionText: 'Sign Up',
                  onTap: controller.moveToSignup,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
