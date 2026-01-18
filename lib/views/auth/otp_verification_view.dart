import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/assets/assets_fonts.dart';
import '../../core/assets/assets_images.dart';
import '../../core/custom_widgets/otp_field.dart';
import '../../core/custom_widgets/round_button.dart';
import '../../core/routes/routes_name.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_style.dart';

class OtpVerificationView extends StatelessWidget {
  const OtpVerificationView({super.key});

  @override
  Widget build(BuildContext context) {
    final appTheme = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final String mobileNumber = Get.arguments ?? "Number not found";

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
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _buildLogo(isDark),
                    _buildLogoText(isDark),
                    _buildDivider(appTheme),
                    const SizedBox(height: 20),
                    _buildOtpCard(appTheme, mobileNumber, context),
                  ],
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

  Widget _buildOtpCard(
    ColorScheme appTheme,
    String mobileNumber,
    BuildContext context,
  ) {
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
            'Verification',
            style: mTextStyle22(
              fontWeight: FontWeight.bold,
              textColor: appTheme.primary,
            ).copyWith(fontFamily: AssetsFonts.typoGraphica),
          ),
          const SizedBox(height: 10),
          RichText(
            textAlign: TextAlign.center,
            text: TextSpan(
              text: "Enter the code sent to \n",
              style: mTextStyle14(textColor: appTheme.surface),
              children: [
                TextSpan(
                  text: "+91 $mobileNumber",
                  style: mTextStyle14(
                    textColor: appTheme.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 30),
          const OtpField(length: 6),
          const SizedBox(height: 30),
          RoundButton(
            title: 'Verify OTP',
            onTap: () {
              Get.toNamed(RoutesName.resetPassword);
            },
          ),
          const SizedBox(height: 15),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Change Number',
              style: mTextStyle13(
                textColor: AppColors.appColor,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
