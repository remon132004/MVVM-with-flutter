import 'package:flutter/material.dart';
import 'package:goldy/core/constants/app_strings.dart';
import 'package:goldy/core/routing/routes.dart';

import '../constants/app_colors.dart';
import '../widgets/customButton.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CustomTextButton(
              text: AppStrings.gold,
              color: AppColors.primaryColor,
              onPressed: () {
                Navigator.pushNamed(context, AppRoutes.goldScreen);
              },
            ),
            SizedBox(height: 15),
            CustomTextButton(
              text: AppStrings.silver,
              color: AppColors.secondaryColor,
              onPressed: () {Navigator.pushNamed(context, AppRoutes.silverScreen);},
            ),
          ],
        ),
      ),
    );
  }
}
