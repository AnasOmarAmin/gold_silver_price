import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/routing/app_routes.dart';
import '../../../../core/widgets/custom_button.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CustomButton(
              text: AppStrings.gold,
              onPressed: () {
                Navigator.pushNamed(context, AppRoutes.gold);
              },
            ),
            const SizedBox(height: 16),
            CustomButton(
              text: AppStrings.silver,
              color: Colors.grey,
              onPressed: () {
                Navigator.pushNamed(context, AppRoutes.silver);
              },
            ),
          ],
        ),
      ),
    );
  }
}
