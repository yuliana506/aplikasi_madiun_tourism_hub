import 'package:aplikasi_magang/data/models/reviewmodel/review_model.dart';
import 'package:aplikasi_magang/util/constants/colors.dart';
import 'package:aplikasi_magang/util/helpers/helper.dart';
import 'package:flutter/material.dart';

class ReviewCard extends StatelessWidget {
  final Review review;
  final VoidCallback onLikeTap;

  const ReviewCard({super.key, required this.review, required this.onLikeTap});

  @override
  Widget build(BuildContext context) {
    final dark = ChelperDictionary.isDarkMode(context);
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: dark ? Ccolors.darkGrey : Ccolors.buttonDisabled,
          ),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 18,
                backgroundColor: Colors.grey.shade300,
                backgroundImage: review.userAvatar != null
                    ? NetworkImage(review.userAvatar!)
                    : null,
                child: review.userAvatar == null
                    ? const Icon(Icons.person, color: Colors.white)
                    : null,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      review.userName,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                        color: dark ? Ccolors.white : Ccolors.darkGrey,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Row(
                      children: [
                        ...List.generate(
                          5,
                          (i) => Icon(
                            Icons.star,
                            size: 14,
                            color: i < review.rating
                                ? Colors.amber
                                : dark
                                ? Ccolors.darkGrey
                                : Colors.grey.shade300,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          review.relativeTime,
                          style: TextStyle(
                            color: dark ? Ccolors.white : Colors.grey.shade600,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            review.comment,
            style: TextStyle(
              fontSize: 14,
              height: 1.4,
              color: dark ? Ccolors.white : Ccolors.darkerGrey,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text(
                'Membantu (${review.likesCount})',
                style: TextStyle(
                  color: dark ? Ccolors.white : Colors.grey.shade600,
                  fontSize: 13,
                ),
              ),
              const SizedBox(width: 4),
              InkWell(
                borderRadius: BorderRadius.circular(20),
                onTap: onLikeTap,
                child: Padding(
                  padding: const EdgeInsets.all(4),
                  child: Icon(
                    review.isLiked ? Icons.thumb_up : Icons.thumb_up_outlined,
                    size: 18,
                    color: review.isLiked
                        ? const Color(0xFF579F2F)
                        : dark
                        ? Ccolors.white
                        : Colors.grey.shade600,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
