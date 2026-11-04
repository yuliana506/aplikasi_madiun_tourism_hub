import 'package:aplikasi_magang/features/authentication/controllers/profile/profile_controller.dart';
import 'package:aplikasi_magang/features/authentication/screens/roadmapscreens/roadmap_screens.dart';
import 'package:aplikasi_magang/util/constants/colors.dart';
import 'package:aplikasi_magang/util/helpers/helper.dart';
import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/state_manager.dart';

class MonumentJourneyCard extends StatelessWidget {
  const MonumentJourneyCard({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = ProfileController.instance;
    final dark = ChelperDictionary.isDarkMode(context);

    return Obx(() {
      final visited = controller.visitedMonuments.value;
      final total = controller.totalMonuments.value;
      final isCompleted = controller.isJourneyCompleted;
      final progress = total > 0 ? visited / total : 0.0;

      return GestureDetector(
        onTap: () {
          print('journey card ditekan');
           Get.to(() => const RoadmapScreens());},
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Ccolors.primary.withOpacity(0.08),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Ccolors.primary, width: 1.5),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: dark
                          ? Ccolors.white.withOpacity(0.2)
                          : Ccolors.white,
                      borderRadius: BorderRadius.circular(22),
                    ),
                    child: Icon(
                      Icons.temple_buddhist,
                      color: dark ? Ccolors.white : Ccolors.primary,
                      size: 22,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Monument Journey',
                          style: Theme.of(context).textTheme.titleSmall?.copyWith(
                            color: dark ? Ccolors.white : Ccolors.primary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          isCompleted
                              ? 'Sudah selesai!'
                              : '$visited dari $total monumen',
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: dark ? Ccolors.white : Ccolors.primary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (isCompleted)
                    Text(
                      'Tamat',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Ccolors.primary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: LinearProgressIndicator(
                        value: progress,
                        minHeight: 8,
                        backgroundColor: dark
                            ? Ccolors.accent.withOpacity(0.2)
                            : Ccolors.white,
                        valueColor: AlwaysStoppedAnimation(Ccolors.primary),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    '$visited/$total',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: dark ? Ccolors.white : Ccolors.primary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      );
    });
  }
}
