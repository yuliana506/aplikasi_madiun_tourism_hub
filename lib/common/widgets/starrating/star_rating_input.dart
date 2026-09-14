import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';

class StarRatingInput extends StatelessWidget {
  const StarRatingInput({super.key, required this.onRatingChanged, required this.initialRating});
  final ValueChanged<double> onRatingChanged;
  final double initialRating;
  @override
  Widget build(BuildContext context) {
    return RatingBar.builder(
        initialRating: initialRating,
        itemSize: 32,
        minRating: 1,
        itemCount: 5,
        direction: Axis.horizontal,
        allowHalfRating: false,
        itemPadding: const EdgeInsets.symmetric(horizontal: 2),
        itemBuilder: (context, _)=> const Icon(
          Icons.start,
          color: Colors.amber,
        ),
        onRatingUpdate: onRatingChanged,

    );
  }
}