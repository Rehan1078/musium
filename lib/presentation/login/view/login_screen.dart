import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:musium/presentation/login/viewmodel/login_viewmodel.dart';
import '../../../core/common/auth/AuthBottomPrompt.dart';
import '../../../core/common/auth/AuthTextField.dart';
import '../../../core/common/auth/OrDivider.dart';
import '../../../core/common/auth/PrimaryAuthButton.dart';
import '../../../core/common/auth/SocialIconButton.dart';
import '../../../core/theme/colors/app_colors.dart';
import '../../../core/theme/text_styles/app_text_styles.dart';

class LogInScreen extends StatelessWidget {
  LogInScreen({super.key});

  final LoginViewmodel controller = Get.put(LoginViewmodel());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundDark,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              /// Back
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
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 28),

              /// Title
              Center(
                child: Text(
                  'Login to your account',
                  style: AppTextStyles.heading.copyWith(
                      fontSize: 24, fontWeight: FontWeight.bold),
                ),
              ),

              const SizedBox(height: 24),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Form(
                  key: controller.formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      /// Email
                      AuthTextField(
                        controller: controller.emailController,
                        hint: 'Email',
                        prefixIcon: Icons.email_outlined,
                        keyboardType: TextInputType.emailAddress,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Email is required';
                          }
                          final emailRegex =
                          RegExp(r'^[\w-.]+@([\w-]+\.)+[\w-]{2,4}$');
                          if (!emailRegex.hasMatch(value.trim())) {
                            return 'Enter a valid email';
                          }
                          return null;
                        },
                      ),

                      const SizedBox(height: 14),

                      /// Password
                      Obx(() => AuthTextField(
                        controller: controller.passwordController,
                        hint: 'Password',
                        prefixIcon: Icons.lock_outline,
                        obscureText: controller.obscurePassword.value,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Password is required';
                          }
                          if (value.length < 6) {
                            return 'At least 6 characters';
                          }
                          return null;
                        },
                        suffixIcon: GestureDetector(
                          onTap: controller.togglePasswordVisibility,
                          child: Icon(
                            controller.obscurePassword.value
                                ? Icons.visibility_off_outlined
                                : Icons.visibility_outlined,
                            color: AppColors.textSecondary,
                            size: 18,
                          ),
                        ),
                      )),

                      const SizedBox(height: 14),

                      /// Remember me
                      Obx(() => Row(
                        children: [
                          SizedBox(
                            width: 20,
                            height: 20,
                            child: Checkbox(
                              value: controller.rememberMe.value,
                              onChanged: controller.toggleRememberMe,
                              activeColor: AppColors.primary,
                              checkColor: Colors.black,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Text(
                            'Remember me',
                            style: AppTextStyles.body.copyWith(
                                fontSize: 13,
                                color: AppColors.textSecondary),
                          ),
                        ],
                      )),

                      const SizedBox(height: 22),

                      /// Login button
                      PrimaryAuthButton(
                        label: 'Log in',
                        onTap: controller.login,
                      ),

                      const SizedBox(height: 16),

                      /// Forgot password
                      Center(
                        child: GestureDetector(
                          onTap: controller.forgotPassword,
                          child: Text(
                            'Forgot the password?',
                            style: AppTextStyles.body.copyWith(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: AppColors.primary,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 28),

                      const OrDivider(label: 'or continue with'),

                      const SizedBox(height: 24),

                      /// Social login
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SocialIconButton(
                            icon: Image.asset('assets/icons/google.png'),
                            onTap: controller.signInWithGoogle,
                          ),
                          const SizedBox(width: 16),
                          SocialIconButton(
                            icon: Image.asset('assets/icons/facebook.png'),
                            onTap: controller.signInWithFacebook,
                          ),
                          const SizedBox(width: 16),
                          SocialIconButton(
                            icon: Image.asset('assets/icons/apple.png'),
                            onTap: controller.signInWithApple,
                          ),
                        ],
                      ),

                      const SizedBox(height: 22),

                      /// Bottom prompt
                      Center(
                        child: AuthBottomPrompt(
                          promptText: "Don't have an account?",
                          actionText: 'Sign Up',
                          onTap: controller.moveToSignup,
                        ),
                      ),

                      const SizedBox(height: 24),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}