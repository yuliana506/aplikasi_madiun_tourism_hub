import 'package:aplikasi_magang/common/widgets/loader/loaders.dart';
import 'package:aplikasi_magang/data/models/monument/monument_model.dart';
import 'package:aplikasi_magang/features/authentication/controllers/monuments/monuments_controller.dart';
import 'package:aplikasi_magang/features/authentication/controllers/profile/profile_controller.dart';
import 'package:aplikasi_magang/features/authentication/controllers/roadmap/roadmap_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ArrivalController extends GetxController {
  final MonumentModel monument;

  ArrivalController(this.monument);

  final RxInt currentStep = 0.obs;
  final RxInt rating = 0.obs;
  final RxBool isLiked = false.obs;
  final RxBool isSubmitting = false.obs;
  final  commentController = TextEditingController();

  final isCommentEmpty = true.obs;
  final RxString commentEd = ''.obs;

  void setRating(int value) => rating.value = value;
  
  @override
  void onInit() {
    bindEmpty();
    super.onInit();

  }
  void bindEmpty() {
    commentController.addListener(() => isCommentEmpty.value = commentController.text.isEmpty);
  }

  void clearCommented() => commentController.clear();

  void gotoLikeStep() {
    if (rating.value == 0) {
      CLoaders.erorrSnackBar(
        title: 'Info',
        message: 'Silahkan beri rating terlebih dulu',
      );
      return;
    }
    currentStep.value = 1;
  }
  

  void toggleLike() => isLiked.value = !isLiked.value;

  void gotoComment() {
    if (!isLiked.value) {
      CLoaders.erorrSnackBar(title: 'Info',
      message: 'Silahkan beri likes terlebih dahulu');
      return;
    }
    currentStep.value = 2;
  }

  Future<void> submitAndFinish() async {
    isSubmitting.value = true;
    try {
      await MonumentsController.instance.submitReview(
        monumentId: monument.id,
        rating: rating.value,
        isLiked: isLiked.value,
        comment:commentController.text
      );

      Get.back();
      CLoaders.successSnackBar(
        title: 'Terimakasih',
        message: 'ulasan kamu berhasil dikirim',
      );

      if (Get.isRegistered<RoadmapController>()) {
        Get.find<RoadmapController>().loadRoadmap();
        
      }if (Get.isRegistered<ProfileController>()) {
        ProfileController.instance.fetchProfile();
      }
    } catch (e) {
      CLoaders.erorrSnackBar(
        title: 'Gagal',
        message: 'Gagal mengirim ulasan: $e');
    }finally{
      isSubmitting.value = false;
    }
  }

  void updateReactiveComment() {
    commentEd.value = commentController.text.trim();
  }

  @override
  void onClose() {
    commentController.dispose();
    super.onClose();
  }
}
