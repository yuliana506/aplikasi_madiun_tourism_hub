import 'package:aplikasi_magang/util/constants/colors.dart';
import 'package:flutter/material.dart';

class RoadmapHeader extends StatelessWidget {
  const RoadmapHeader({
    super.key,
    required this.visited,
    required this.total,
    required this.dark,
  });

  final int visited;
  final int total;
  final bool dark;

  @override
  Widget build(BuildContext context) {
    final progress = total > 0 ? visited / total : 0.0;
    final isDone = total > 0  && visited >= total ;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          Text('monument journey',
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
            color: Ccolors.primary,fontWeight: FontWeight.bold
          ),),
          const SizedBox(height: 6,),
          Text(isDone ? 'selesai! $visited/$total  ' : 'sedang berlangsung $visited/$total',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: dark? Ccolors.white : Ccolors.darkGrey
          ), ),
          const SizedBox(height: 12,),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 14,
              backgroundColor: Ccolors.darkGrey,
              valueColor: const AlwaysStoppedAnimation(Ccolors.primary),
            ),
          )

        ],
      ),
    );
  }
}
