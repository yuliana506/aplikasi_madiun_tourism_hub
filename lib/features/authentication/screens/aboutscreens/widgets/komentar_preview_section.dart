import 'package:aplikasi_magang/features/authentication/controllers/review/review_controller.dart';
import 'package:aplikasi_magang/features/authentication/screens/commentscreens/widgets/comments_screen.dart';
import 'package:aplikasi_magang/features/authentication/screens/commentscreens/widgets/review_card.dart';
import 'package:aplikasi_magang/util/constants/colors.dart';
import 'package:aplikasi_magang/util/helpers/helper.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class KomentarPreviewSection extends StatelessWidget {
  final int monumentId;

  const KomentarPreviewSection({super.key, required this.monumentId});

  @override
  Widget build(BuildContext context) {
    final dark = ChelperDictionary.isDarkMode(context);
    final controller = Get.put(
      ReviewController(monumentId: monumentId),
      tag: 'review_$monumentId',
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'komentar',
          style: TextStyle(
            color: Color(0xFF579F2F),
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        const SizedBox(height: 8),
        Obx(() {
          if (controller.isLoading.value) {
            return const Padding(
              padding: EdgeInsets.symmetric(vertical: 12),
              child: Center(child: CircularProgressIndicator()),
            );
          }

          final first = controller.firstReview;
          if (first == null) {
            return const Padding(
              padding: EdgeInsets.symmetric(vertical: 12),
              child: Text('Belum ada komentar untuk monumen ini.'),
            );
          }

          return Container(
            decoration: BoxDecoration(
              border: Border.all(
                color: dark ? Ccolors.darkGrey : Ccolors.grey.withOpacity(0.5),
              ),
              borderRadius: BorderRadius.circular(8),
            ),
            child: ReviewCard(
              review: first,
              onLikeTap: () => controller.toggleLike(first),
            ),
          );
        }),
        const SizedBox(height: 4),
        Center(
          child: TextButton(
            onPressed: () =>
                Get.to(() => CommentsScreen(monumentId: monumentId)),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Lihat Semua',
                  style: TextStyle(
                    color: Ccolors.info,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                Icon(Icons.chevron_right, size: 20, color: Colors.blue),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
