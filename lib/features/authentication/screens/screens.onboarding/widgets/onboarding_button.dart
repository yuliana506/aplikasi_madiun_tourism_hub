import 'package:aplikasi_magang/features/authentication/controller.onboarding/onboarding_controller.dart';
import 'package:aplikasi_magang/util/constants/colors.dart';
import 'package:flutter/material.dart';

class ButtonOnBoarding extends StatelessWidget {
  const ButtonOnBoarding({super.key});

  @override
  Widget build(BuildContext context) {

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 58),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          TextButton(
            onPressed: () => OnBoardingController.instance.skipPage(),
            child: Text(
              'SKIP',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
          ),

          ElevatedButton(
            onPressed: () => OnBoardingController.instance.nextpage(),
            style: ElevatedButton.styleFrom(
              backgroundColor: Ccolors.primary,
              padding: EdgeInsets.symmetric(horizontal: 36, vertical: 20),
              elevation: 8,
              shadowColor: Ccolors.secondary.withOpacity(0.5),
              side: BorderSide.none,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(50),
              ),
            ),
            child: const Text('NEXT'),
          ),
        ],
      ),
    );
  }
}

