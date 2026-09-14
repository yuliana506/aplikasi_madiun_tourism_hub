import 'package:aplikasi_magang/data/models/monument/monument_model.dart';
import 'package:aplikasi_magang/features/authentication/controllers/arrival/arrival_controller.dart';
import 'package:aplikasi_magang/features/authentication/screens/account/main%20profile/widgets/text_form_edit.dart';
import 'package:aplikasi_magang/util/constants/colors.dart';
import 'package:aplikasi_magang/util/constants/text_string.dart';
import 'package:flutter/material.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:lottie/lottie.dart';

class CommentStep extends StatelessWidget {
  const CommentStep({super.key, 
  required this.monument, 
  required this.controller});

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
                Ctext.commentTitle,
                style: Theme.of(
                  context,
                ).textTheme.headlineLarge?.copyWith(color: Ccolors.darkGrey),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 5),
              Text(
                Ctext.commentCaption,
                style: Theme.of(
                  context,
                ).textTheme.titleLarge?.copyWith(color: Ccolors.darkGrey),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
            CtextEditForm(
                  labelText: 'masukkan komentar', 
                  controller: controller.commentController, 
                  isEmptyObs: controller.isCommentEmpty, 
                  onClearPressed: controller.clearCommented),
              
              const SizedBox(height: 5),
              SizedBox(
                height: 400,
                child: Lottie.asset(
                  'assets/json/kawai_comment.json',
                  fit: BoxFit.contain,
                ),
              ),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                child: Obx( () =>
                   ElevatedButton(
                    onPressed: controller.isSubmitting.value
                    ? null
                    : () => controller.submitAndFinish(),
                    style: ElevatedButton.styleFrom(
                      side: BorderSide.none,
                      backgroundColor: Ccolors.warning,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    child: const Text(
                      Ctext.commentCaption,
                      style: TextStyle(color: Colors.white),
                    ),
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