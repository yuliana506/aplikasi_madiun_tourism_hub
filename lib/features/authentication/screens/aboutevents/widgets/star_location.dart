import 'package:aplikasi_magang/util/constants/colors.dart';
import 'package:aplikasi_magang/util/helpers/helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';

class CStarPlace extends StatelessWidget {
  const CStarPlace({super.key, required this.rating, required this.totalLikes});

  final double rating;
  final int totalLikes;
  @override
  Widget build(BuildContext context) {
    final dark = ChelperDictionary.isDarkMode(context);
    final textStyle = Theme.of(context).textTheme.labelMedium!.apply(
      color: dark ? Colors.white : Ccolors.darkGrey,
      fontWeightDelta: 4,
    );
    return Row(
      children: [
        RatingBar.builder(
          initialRating: rating,
          itemSize: 16,
          minRating: 1,
          itemCount: 5,
          direction: Axis.horizontal,
          allowHalfRating: true,
          ignoreGestures: true,
          itemPadding: const EdgeInsets.symmetric(horizontal: 1),
          itemBuilder: (context, _) =>
              const Icon(Icons.star, color: Colors.amber),
          onRatingUpdate: (_){},
        ),
        const SizedBox(width: 4,),
        Text(rating.toStringAsFixed(1), style: textStyle,),
        const SizedBox(width: 12),
        Icon(Icons.favorite, size: 16, color: Ccolors.error,),
        const SizedBox(width: 4,),
        Text('$totalLikes', style: textStyle,),
        
      ],
    );
  }
}
