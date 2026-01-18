import 'package:flutter/material.dart';
import 'package:linear_progress_bar/linear_progress_bar.dart';
import '../../theme/app_colors.dart';

class AppBarLoadingWidget extends StatelessWidget {
  final bool isLoading;

  const AppBarLoadingWidget({super.key, required this.isLoading});

  @override
  Widget build(BuildContext context) {
    return isLoading
        ? LinearProgressBar(
            maxSteps: 100,
            currentStep: 0,
            progressColor: AppColors.appColor,
            backgroundColor: AppColors.appColor.withOpacity(0.1),
            minHeight: 3,
          )
        : const SizedBox(height: 3);
  }
}
