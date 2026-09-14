import 'package:aplikasi_magang/data/models/monument/monument_model.dart';
import 'package:aplikasi_magang/features/authentication/controllers/arrival/arrival_controller.dart';
import 'package:aplikasi_magang/util/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:get/state_manager.dart';

class LikesStep extends StatelessWidget {
  const LikesStep({
    super.key,
    required this.monument,
    required this.controller,
  });

  final MonumentModel monument;
  final ArrivalController controller;
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          'Apakah anda menyukai\n${monument.name}?',
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 32),
        Obx(
          () => GestureDetector(
            onTap: controller.toggleLike,
            child: Icon(
              controller.isLiked.value ? Icons.favorite : Icons.favorite_border,
              color: Colors.red,
              size: 80,
            ),
          ),
        ),
        const SizedBox(height: 12),
        Text(
          controller.isLiked.value
              ? 'Anda menyukai monument ini'
              : 'ketuk untuk menyukai',
          style: const TextStyle(color: Colors.grey),
        ),
        const Spacer(),
        Obx(
          () => SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: controller.isSubmitting.value
                  ? null
                  : controller.submitAndFinish,
              style: ElevatedButton.styleFrom(
                backgroundColor: Ccolors.primary,
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
              child: controller.isSubmitting.value
                  ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                  : const Text(
                      'Selesai',
                      style: TextStyle(color: Colors.white),
                    ),
            ),
          ),
        ),
      ],
    );
  }
}
