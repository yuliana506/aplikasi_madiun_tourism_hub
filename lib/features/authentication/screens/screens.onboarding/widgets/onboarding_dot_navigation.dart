import 'package:aplikasi_magang/features/authentication/controller.onboarding/onboarding_controller.dart';
import 'package:aplikasi_magang/util/constants/colors.dart';
import 'package:flutter/widgets.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class OnboardingDot extends StatelessWidget {
  const OnboardingDot({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final controller = OnBoardingController.instance;
    return Positioned(
      top: MediaQuery.of(context).padding.top + 440,
      left: 0,
      right: 0,
    
      child: Center(
        child: SmoothPageIndicator(
          controller:controller.pageController,
          onDotClicked: controller.dotNavigatonClick,
          count: 3,
          effect: SwapEffect(
            activeDotColor: Ccolors.primary,
            dotWidth: 10,
            dotHeight: 10,
            spacing: 6,
          ),
        ),
      ),
    );
  }
}

