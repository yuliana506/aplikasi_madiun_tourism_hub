import 'package:aplikasi_magang/data/models/roadmapmodel/roadmap_item.dart';
import 'package:aplikasi_magang/util/constants/colors.dart';
import 'package:flutter/material.dart';

class StatusBadge extends StatelessWidget {
  const StatusBadge({super.key, required this.status, required this.accent});

  final RoadmapStatus status;
  final Color accent;



  @override
  Widget build(BuildContext context) {
  late final IconData icon;
  late final Color background;
  late final Color iconColor;

  switch (status) {
    case RoadmapStatus.completed:
    icon = Icons.star;
    background = Ccolors.white;
    iconColor = Colors.amber;
      break;
    case RoadmapStatus.unlocked:
    icon = Icons.near_me;
    background = Ccolors.primary;
    iconColor = Colors.white;
      break;
    case RoadmapStatus.locked:
    icon = Icons.lock;
    background = Ccolors.grey;
    iconColor = Colors.white;
      break;
  }
  

    return  Container(
      width: 36,
      height: 36,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: background,
        border: Border.all(color: accent, width: 2),
        ),
        child: Icon(icon, size: 20, color: iconColor,),
        
    );
  }
}