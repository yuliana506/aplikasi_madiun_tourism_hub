import 'package:aplikasi_magang/features/authentication/screens/aboutscreens/widgets/star_location.dart';
import 'package:aplikasi_magang/util/constants/colors.dart';
import 'package:flutter/material.dart';

class ImageDummy extends StatelessWidget {
  const ImageDummy({
    super.key,
    this.monument,
    required this.distanceText,
    required this.onTrack,
  });

  final dynamic monument;
  final String distanceText;
  final VoidCallback onTrack;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 214,
      decoration: BoxDecoration(
        color: Ccolors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [BoxShadow(color: Ccolors.secondary, blurRadius: 12)],
        image: (monument.imageUrl ?? '').isNotEmpty
            ? DecorationImage(
                image: NetworkImage(monument.imageUrl!),
                fit: BoxFit.cover,
              )
            : null,
      ),

      child: Stack(
        children: [
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  height: 20,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Ccolors.white.withOpacity(0.1),
                        Ccolors.white.withOpacity(0.2),
                        Ccolors.white,
                      ],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                  ),
                ),
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(color: Ccolors.white),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 20,
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                monument.name,
                                style: Theme.of(context)
                                    .textTheme
                                    .headlineSmall!
                                    .copyWith(color: Ccolors.darkerGrey),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: 5),
                              CStarPlace(
                                rating: monument.averageRating ?? 0,
                                totalLikes: monument.totalLikes ?? 0,
                              ),
                              const SizedBox(height: 5),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Icon(
                                    Icons.directions_walk,
                                    size: 14,
                                    color: Ccolors.darkGrey,
                                  ),
                                  const SizedBox(width: 3),
                                  Flexible(
                                    child: Text(
                                      distanceText,
                                      style: Theme.of(context)
                                          .textTheme
                                          .labelSmall!
                                          .copyWith(color: Ccolors.darkGrey),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 12),
                        ElevatedButton(
                          onPressed: onTrack,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Ccolors.primary,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadiusGeometry.circular(20),
                              side: BorderSide.none,
                            ),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            child: Text(
                              'More',
                              style: Theme.of(context).textTheme.labelSmall!
                                  .copyWith(color: Ccolors.white),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
