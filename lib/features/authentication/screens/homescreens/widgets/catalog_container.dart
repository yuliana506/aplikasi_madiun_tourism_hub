import 'package:aplikasi_magang/common/widgets/containers/containers.dart';
import 'package:aplikasi_magang/common/widgets/icons/rounded_icons.dart';
import 'package:aplikasi_magang/common/widgets/images/Crounded_image.dart';
import 'package:aplikasi_magang/data/models/monument/monument_model.dart';
import 'package:aplikasi_magang/features/authentication/screens/homescreens/widgets/title_catalog.dart';
import 'package:aplikasi_magang/util/constants/colors.dart';
import 'package:aplikasi_magang/util/constants/sizes.dart';
import 'package:aplikasi_magang/util/helpers/helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';

class CcatalogContainer extends StatelessWidget {
  const CcatalogContainer({
    super.key,
    required this.name,
    required this.imageUrl,
    required this.rating,
    required this.onTap,
    required this.monuments,
    this.onEventTap,
    required this.totalLikes,
  });

  final String name;
  final double rating;
  final String imageUrl;
  final VoidCallback onTap;
  final List<MonumentModel> monuments;
  final ValueChanged<MonumentModel>? onEventTap;
  final int totalLikes;

  @override
  Widget build(BuildContext context) {
    final dark = ChelperDictionary.isDarkMode(context);
    final textStyle = Theme.of(
      context,
    ).textTheme.labelMedium!.apply(color: Colors.white, fontWeightDelta: 4);
    // final monumentsController = Get.find<MonumentsController>();
    if (monuments.isEmpty) {
      return const SizedBox.shrink();
    }
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 175,
        padding: const EdgeInsets.all(1),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(Csizes.cardRadiusLg),
          color: dark ? Ccolors.darkGrey : Ccolors.white,
        ),
        child: Column(
          children: [
            // image spot foto
            CcircularContainer(
              height: 180,

              backgroundColor: dark ? Ccolors.dark : Ccolors.white,
              child: Stack(
                // image spot foto
                children: [
                  CimageRounded(
                    imageUrl: imageUrl.isNotEmpty
                        ? imageUrl
                        : (monuments.first.imageUrl ?? ''),
                    isNetworkImage: true,
                  ),

                  // detail Name place , like, review star
                  Stack(
                    children: [
                      Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Container(
                            height: 56,
                            width: 175,
                            decoration: BoxDecoration(
                              color: Ccolors.darkGrey.withOpacity(0.6),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 14,
                                vertical: 7,
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // title foto and icon like
                                  // title
                                  CtitleCatalog(title: name, maxLines: 1),
                                  SizedBox(height: 2),
                                  Row(
                                    children: [
                                      RatingBar.builder(
                                        initialRating: rating,
                                        itemSize: 16,
                                        minRating: 1,
                                        itemCount: 5,
                                        direction: Axis.horizontal,
                                        allowHalfRating: true,
                                        ignoreGestures: true,
                                        itemPadding: const EdgeInsets.symmetric(
                                          horizontal: 1,
                                        ),
                                        itemBuilder: (context, _) => const Icon(
                                          Icons.star,
                                          color: Colors.amber,
                                        ),
                                        onRatingUpdate: (_) {},
                                      ),
                                      const SizedBox(width: 2),
                                      Text(
                                        rating.toStringAsFixed(1),
                                        style: textStyle,
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                      // favorite icon
                      Positioned(
                        right: 12,
                        top: 12,
                        child: Column(
                          children: [
                            Icon(
                              Icons.favorite,
                              size: 20,
                              color: Ccolors.white,
                            ),
                            const SizedBox(height: 2),
                            Text('$totalLikes', style: textStyle),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
