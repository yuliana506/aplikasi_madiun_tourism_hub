import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';

class StarRatingDisplay extends StatelessWidget {
  const StarRatingDisplay({super.key, required this.rating});


  final double rating;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 2),
      child: Row(
        children: [
          RatingBarIndicator(
            itemBuilder: (context, _) => const Icon(
              Icons.star,
              color: Colors.amber,
            )
            ),
            const SizedBox(width: 4),
            Text(rating.toStringAsFixed(1),
            style: Theme.of(context).textTheme.labelMedium!.apply(
              color: Colors.white,
              fontWeightDelta: 4,
            ),)
        ],
      ),);
  }
}