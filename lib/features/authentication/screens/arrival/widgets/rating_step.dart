import 'package:aplikasi_magang/data/models/monument/monument_model.dart';
import 'package:aplikasi_magang/features/authentication/controllers/arrival/arrival_controller.dart';
import 'package:aplikasi_magang/util/constants/colors.dart';
import 'package:aplikasi_magang/util/constants/text_string.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';

class RatingStep extends StatelessWidget {
  const RatingStep({
    super.key,
    required this.monument,
    required this.controller,
  });

  final MonumentModel monument;
  final ArrivalController controller;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Ccolors.accent, Ccolors.primary], 
        ),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 35, vertical: 24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                Ctext.ratingTitle,
                style: Theme.of(
                  context,
                ).textTheme.headlineLarge?.copyWith(color: Ccolors.darkGrey),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 5),
              Text(
                Ctext.ratingCaption,
                style: Theme.of(
                  context,
                ).textTheme.titleLarge?.copyWith(color: Ccolors.darkGrey),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              Obx(
                () => Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(5, (index) {
                    final starIndex = index + 1;
                    return IconButton(
                      onPressed: () => controller.setRating(starIndex),
                      icon: Icon(
                        starIndex <= controller.rating.value
                            ? Icons.star
                            : Icons.star,
                        color: starIndex <= controller.rating.value
                            ? Ccolors.warning
                            : Colors.black.withOpacity(0.4),
                      ),
                      iconSize: 36,
                    );
                  }),
                ),
              ),
              const SizedBox(height: 5),
              SizedBox(
                height: 400,
                child: Lottie.asset(
                  'assets/json/kawai_sucess.json',
                  fit: BoxFit.contain,
                ),
              ),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: controller.gotoLikeStep,
                  style: ElevatedButton.styleFrom(
                    side: BorderSide.none,
                    backgroundColor: Ccolors.warning,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  child: const Text(
                    Ctext.ratingbutton,
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
