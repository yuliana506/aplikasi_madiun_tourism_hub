import 'package:aplikasi_magang/util/constants/colors.dart';
import 'package:flutter/material.dart';

class MonumentPreviewCard extends StatelessWidget {
  const MonumentPreviewCard({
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
      decoration: BoxDecoration(
        color: Ccolors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [BoxShadow(color: Ccolors.black, blurRadius: 12)],
      ),
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: SizedBox(
              width: 70,
              height: 70,
              child: (monument.imageUrl ?? '').isNotEmpty
                  ? Image.network(monument.imageUrl, fit: BoxFit.cover)
                  : Container(color: Ccolors.grey),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  monument.name,
                  style: Theme.of(
                    context,
                  ).textTheme.bodySmall?.copyWith(color: Ccolors.black),
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(Icons.star, color: Colors.amber, size: 16),
                    const SizedBox(width: 2),
                    Text('${monument.averageRating ?? 0}'),
                    const SizedBox(width: 10),
                    Icon(
                      Icons.directions_walk,
                      size: 16,
                      color: Ccolors.darkGrey,
                    ),
                    const SizedBox(width: 2),
                    Flexible(child: Text(distanceText, overflow:TextOverflow.ellipsis,)),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          ElevatedButton(
            onPressed: onTrack,
            style: ElevatedButton.styleFrom(
              backgroundColor: Ccolors.primary,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            ),
            child: const Text('Track', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}
