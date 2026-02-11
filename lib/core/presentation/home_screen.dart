import 'package:flutter/material.dart';
import 'package:goldy/core/constants/app_strings.dart';

import '../constants/app_colors.dart';
import '../widgets/customButton.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            customTextButton(text: AppStrings.gold, color: AppColors.primaryColor),
            SizedBox(height: 15),
            customTextButton(text: AppStrings.silver, color: AppColors.secondaryColor),
          ],
        ),
      ),
    );
  }
}

