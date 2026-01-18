import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:med_teem_app/core/assets/assets_fonts.dart';
import 'package:med_teem_app/core/assets/assets_images.dart';
import 'package:med_teem_app/core/custom_widgets/custom_text_field.dart';
import 'package:med_teem_app/core/custom_widgets/round_button.dart';
import 'package:med_teem_app/core/theme/app_colors.dart';
import 'package:med_teem_app/core/theme/app_text_style.dart';
import '../../core/routes/routes_name.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final appTheme = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: appTheme.background,
      body: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  AppColors.appColor.withOpacity(0.05),
                  AppColors.appColor.withOpacity(0.1),
                ],
              ),
            ),
          ),
          Positioned(
            top: -30,
            left: -30,
            child: _buildBlurCircle(100, AppColors.appColor),
          ),
          Positioned(
            bottom: -30,
            right: -50,
            child: _buildBlurCircle(200, AppColors.appColor.withOpacity(0.7)),
          ),

          SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 28.0),
                child: Form(
                  key: _formKey,
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const SizedBox(height: 20),
                      Container(
                        padding: const EdgeInsets.all(5),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.appColor.withOpacity(0.3),
                              blurRadius: 50,
                              spreadRadius: 3,
                            ),
                          ],
                        ),
                        child: ClipOval(
                          child: Image.asset(
                            AssetsImages.appLogo2,
                            height: 100,
                            width: 100,
                            fit: BoxFit.cover,
                            color: isDark ? Colors.white : null,
                          ),
                        ),
                      ),

                      SizedBox(
                        width: 230,
                        child: Image.asset(
                          AssetsImages.appLogo3,
                          height: 80,
                          color: isDark ? Colors.white : null,
                          fit: BoxFit.contain,
                        ),
                      ),

                      const SizedBox(height: 10),
                      Container(
                        height: 2,
                        width: 100,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              appTheme.background,
                              AppColors.appColor,
                              appTheme.background,
                            ],
                          ),
                        ),
                      ),

                      const SizedBox(height: 20),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 26,
                          vertical: 17,
                        ),
                        decoration: BoxDecoration(
                          color: appTheme.background.withOpacity(0.7),
                          borderRadius: BorderRadius.circular(30),
                          border: Border.all(
                            color: AppColors.appColor,
                            width: 0.5,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.appColor.withOpacity(0.1),
                              blurRadius: 10,
                            ),
                          ],
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              'Login',
                              style: mTextStyle22(
                                fontWeight: FontWeight.bold,
                                textColor: appTheme.primary,
                              ).copyWith(fontFamily: AssetsFonts.typoGraphica,letterSpacing: 3),
                            ),
                            const SizedBox(height: 30),

                            CustomTextField(
                              controller: _emailController,
                              hintText: 'Username/Email',
                              prefixIcon: Icons.alternate_email_rounded,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Enter username or email';
                                }
                                return null;
                              },
                            ),
                            const SizedBox(height: 20),

                            CustomTextField(
                              controller: _passwordController,
                              hintText: 'Password',
                              prefixIcon: Icons.lock_outline_rounded,
                              isPassword: _obscurePassword,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Enter password';
                                }
                                return null;
                              },
                              suffixIcon: IconButton(
                                icon: Icon(
                                  _obscurePassword
                                      ? Icons.visibility_off_rounded
                                      : Icons.visibility_rounded,
                                  color: AppColors.appGray,
                                  size: 20,
                                ),
                                onPressed: () {
                                  setState(() {
                                    _obscurePassword = !_obscurePassword;
                                  });
                                },
                              ),
                            ),
                            const SizedBox(height: 20),

                            RoundButton(
                              title: 'Login',
                              onTap: () {
                                if (_formKey.currentState!.validate()) {
                                  Get.offAllNamed(RoutesName.dashboard);
                                }
                              },
                            ),
                            const SizedBox(height: 15),
                            TextButton(
                              onPressed: () {
                                Get.toNamed(RoutesName.forgotPassword);
                              },
                              child: Text(
                                'Forgot Password?',
                                style: mTextStyle12(
                                  textColor: appTheme.surface,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 40),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBlurCircle(double size, Color color) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(shape: BoxShape.circle, color: color),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 50, sigmaY: 50),
        child: Container(color: Colors.transparent),
      ),
    );
  }
}
