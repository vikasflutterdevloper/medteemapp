import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/assets/assets_fonts.dart';
import '../../core/assets/assets_images.dart';
import '../../core/custom_widgets/custom_text_field.dart';
import '../../core/custom_widgets/round_button.dart';
import '../../core/routes/routes_name.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_style.dart';

class ResetPasswordView extends StatefulWidget {
  const ResetPasswordView({super.key});

  @override
  State<ResetPasswordView> createState() => _ResetPasswordViewState();
}

class _ResetPasswordViewState extends State<ResetPasswordView> {
  final _formKey = GlobalKey<FormState>();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  @override
  void dispose() {
    _passwordController.dispose();
    _confirmPasswordController.dispose();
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
          _buildBackground(appTheme),
          _buildBlobs(),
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
                      _buildLogo(isDark),
                      _buildLogoText(isDark),
                      _buildDivider(appTheme),
                      const SizedBox(height: 20),
                      _buildResetCard(appTheme),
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

  Widget _buildBackground(ColorScheme appTheme) {
    return Container(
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
    );
  }

  Widget _buildBlobs() {
    return Stack(
      children: [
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
      ],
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

  Widget _buildLogo(bool isDark) {
    return Container(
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
    );
  }

  Widget _buildLogoText(bool isDark) {
    return SizedBox(
      width: 230,
      child: Image.asset(
        AssetsImages.appLogo3,
        height: 80,
        color: isDark ? Colors.white : null,
        fit: BoxFit.contain,
      ),
    );
  }

  Widget _buildDivider(ColorScheme appTheme) {
    return Container(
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
    );
  }

  Widget _buildResetCard(ColorScheme appTheme) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 30),
      decoration: BoxDecoration(
        color: appTheme.background.withOpacity(0.7),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: AppColors.appColor, width: 0.5),
        boxShadow: [
          BoxShadow(color: AppColors.appColor.withOpacity(0.1), blurRadius: 10),
        ],
      ),
      child: Column(
        children: [
          Text(
            'Reset Password',
            style: mTextStyle22(
              fontWeight: FontWeight.bold,
              textColor: appTheme.primary,
            ).copyWith(fontFamily: AssetsFonts.typoGraphica),
          ),
          const SizedBox(height: 30),
          CustomTextField(
            controller: _passwordController,
            hintText: 'New Password',
            prefixIcon: Icons.lock_outline_rounded,
            isPassword: _obscurePassword,
            validator: (value) {
              if (value == null || value.isEmpty) return 'Enter password';
              if (value.length < 6) return 'Minimum 6 characters';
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
              onPressed: () =>
                  setState(() => _obscurePassword = !_obscurePassword),
            ),
          ),
          const SizedBox(height: 20),
          CustomTextField(
            controller: _confirmPasswordController,
            hintText: 'Confirm Password',
            prefixIcon: Icons.lock_reset_rounded,
            isPassword: _obscureConfirmPassword,
            validator: (value) {
              if (value != _passwordController.text)
                return 'Passwords do not match';
              return null;
            },
            suffixIcon: IconButton(
              icon: Icon(
                _obscureConfirmPassword
                    ? Icons.visibility_off_rounded
                    : Icons.visibility_rounded,
                color: AppColors.appGray,
                size: 20,
              ),
              onPressed: () => setState(
                () => _obscureConfirmPassword = !_obscureConfirmPassword,
              ),
            ),
          ),
          const SizedBox(height: 30),
          RoundButton(
            title: 'Update Password',
            onTap: () {
              if (_formKey.currentState!.validate()) {
                Get.offAllNamed(RoutesName.login);
              }
            },
          ),
        ],
      ),
    );
  }
}
