import 'package:aplikasi_magang/data/models/monument/monument_model.dart';
import 'package:aplikasi_magang/features/authentication/controllers/arrival/arrival_controller.dart';
import 'package:aplikasi_magang/features/authentication/screens/arrival/widgets/comment_step.dart';
import 'package:aplikasi_magang/features/authentication/screens/arrival/widgets/like_screens.dart';
import 'package:aplikasi_magang/features/authentication/screens/arrival/widgets/rating_step.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ArrivalScreens extends StatelessWidget {
  const ArrivalScreens({super.key, required this.monument});

  final MonumentModel monument;

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ArrivalController(monument));

    return Scaffold(
            body: Obx(() {
              switch (controller.currentStep.value) {
                case 0:
                  return RatingStep(monument: monument, controller: controller);
                case 1:
                  return LikesScreens(monument: monument, controller: controller);
                case 2:
                  return CommentStep(monument: monument, controller: controller);
                default:
                  return RatingStep(monument: monument, controller: controller);
              }

              
            }),
          );
  }
}