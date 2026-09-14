import 'package:aplikasi_magang/features/authentication/controllers/review/review_controller.dart';
import 'package:aplikasi_magang/features/authentication/screens/commentscreens/widgets/review_card.dart';
import 'package:aplikasi_magang/util/constants/colors.dart';
import 'package:aplikasi_magang/util/helpers/helper.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CommentsScreen extends StatelessWidget {
  final int monumentId;

  const CommentsScreen({super.key, required this.monumentId});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(
      ReviewController(monumentId: monumentId),
      tag: 'review_$monumentId',
    );
    final dark = ChelperDictionary.isDarkMode(context);

    return Scaffold(
      backgroundColor: dark ? Ccolors.black : Ccolors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios,
            color: dark ? Ccolors.white : Ccolors.darkerGrey,
          ),
          onPressed: () => Get.back(),
        ),
        title: Text(
          'Semua Komentar',
          style: Theme.of(
            context,
          ).textTheme.headlineMedium!.apply(color: Ccolors.primary),
        ),
        centerTitle: true,
      ),
      body: RefreshIndicator(
        onRefresh: controller.fetchReviews,
        child: Obx(() {
          if (controller.isLoading.value) {
            return const Center(child: CircularProgressIndicator());
          }

          if (controller.errorMessage.value != null) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(controller.errorMessage.value!),
                  TextButton(
                    onPressed: controller.fetchReviews,
                    child: const Text('Coba lagi'),
                  ),
                ],
              ),
            );
          }

          if (controller.reviews.isEmpty) {
            return const Center(child: Text('Belum ada komentar.'));
          }

          return ListView.builder(
            itemCount: controller.reviews.length,
            itemBuilder: (context, index) {
              final review = controller.reviews[index];
              return ReviewCard(
                review: review,
                onLikeTap: () => controller.toggleLike(review),
              );
            },
          );
        }),
      ),
    );
  }
}
