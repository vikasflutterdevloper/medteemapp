import 'package:get/get.dart';
import 'package:med_teem_app/core/routes/routes_name.dart';
import 'package:med_teem_app/views/auth/login_view.dart';
import 'package:med_teem_app/views/auth/otp_verification_view.dart';
import 'package:med_teem_app/views/auth/forgot_password_view.dart';
import 'package:med_teem_app/views/auth/reset_password_view.dart';
import 'package:med_teem_app/views/dashboard/main_navigation_view.dart';
import 'package:med_teem_app/views/splash/splash_view.dart';

class AppRoutes {
  static appRoutes() => [
    GetPage(name: RoutesName.splash, page: () => const SplashView()),
    GetPage(name: RoutesName.login, page: () => const LoginView()),
    GetPage(
      name: RoutesName.forgotPassword,
      page: () => const ForgotPasswordView(),
    ),
    GetPage(
      name: RoutesName.otpVerification,
      page: () => const OtpVerificationView(),
    ),
    GetPage(
      name: RoutesName.resetPassword,
      page: () => const ResetPasswordView(),
    ),
    GetPage(name: RoutesName.dashboard, page: () => const MainNavigationView()),
  ];
}
