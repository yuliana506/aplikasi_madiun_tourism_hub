import 'package:aplikasi_magang/common/widgets/containers/containers.dart';
import 'package:aplikasi_magang/common/widgets/images/Crounded_image.dart';
import 'package:aplikasi_magang/data/models/events/event_models.dart';
import 'package:aplikasi_magang/features/catalog/controller/simple_home_controller.dart';
import 'package:aplikasi_magang/util/constants/colors.dart';
import 'package:aplikasi_magang/util/constants/sizes.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CcatalogSlider extends StatelessWidget {
  const CcatalogSlider({
    super.key,
    required this.events,
    required this.onEventTap,
  });

  final List<EventModel> events;
  final ValueChanged<EventModel> onEventTap;

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<HomeController>();
    // final events = Get.find<EventController>();

    if (events.isEmpty) {
      return const SizedBox.shrink();
    }
    return Column(
      children: [
        CarouselSlider(
          options: CarouselOptions(
            autoPlay: true,
            autoPlayInterval: Duration(seconds: 4),
            autoPlayAnimationDuration: Duration(milliseconds: 800),
            viewportFraction: 1.1,
            onPageChanged: (index, _) => controller.updatePageIndicator(index),
          ),
          items: events.map((event) {
            return GestureDetector(
              onTap: () => onEventTap(event),
              child: CimageRounded(imageUrl: event.bannerImage ?? ''),
            );
          }).toList(),
        ),
        const SizedBox(height: Csizes.spaceBtwItems),
        Center(
          child: Obx(
            () => Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                for (int i = 0; i < events.length; i++)
                  CcircularContainer(
                    height: 6,
                    width: 6,
                    backgroundColor: controller.caraouselCurrentIndex.value == i
                        ? Ccolors.primary
                        : Ccolors.grey,
                    margin: const EdgeInsets.only(right: 4),
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
