import 'package:aplikasi_magang/features/authentication/controller.onboarding/onboarding_controller.dart';
import 'package:aplikasi_magang/features/authentication/screens/screens.onboarding/widgets/onboarding_button.dart';
import 'package:aplikasi_magang/features/authentication/screens/screens.onboarding/widgets/onboarding_dot_navigation.dart';
import 'package:aplikasi_magang/features/authentication/screens/screens.onboarding/widgets/onboarding_page.dart';
import 'package:aplikasi_magang/util/constants/image_strings.dart';
import 'package:aplikasi_magang/util/constants/text_string.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';

class Onboarding extends StatelessWidget {
  const Onboarding({super.key});

  @override
  Widget build(BuildContext context) {
  final controller = Get.put(OnBoardingController());
    return Scaffold(
      body: Stack(
        children: [
          PageView(
            controller: controller.pageController,
            onPageChanged: controller.updatePageIndicator,
            children: [
              const OnBoardingPage(
                image: Cimage.onboarding1,
                title: Ctext.onBoardingTitle1,
                subtitle: Ctext.onBoardingSubTitle1,
              ),
              const OnBoardingPage(
                image: Cimage.onboarding2,
                title: Ctext.onBoardingTitle2,
                subtitle: Ctext.onBoardingSubTitle2,
              ),
              const OnBoardingPage(
                image: Cimage.onboarding3,
                title: Ctext.onBoardingTitle3,
                subtitle: Ctext.onBoardingSubTitle3,
              ),
            ],
          ),
          Positioned(
            bottom: MediaQuery.of(context).padding.bottom + 20,
            left: 0,
            right: 0,
            child: ButtonOnBoarding(),
          ),

          // dot onboarding
          const OnboardingDot(),
        ],
      ),
    );
  }
}

