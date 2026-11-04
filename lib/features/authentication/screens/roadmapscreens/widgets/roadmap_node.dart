import 'package:aplikasi_magang/data/models/roadmapmodel/roadmap_item.dart';
import 'package:aplikasi_magang/features/authentication/screens/roadmapscreens/widgets/node_avatar.dart';
import 'package:aplikasi_magang/features/authentication/screens/roadmapscreens/widgets/roadmap_path_painter.dart';
import 'package:aplikasi_magang/util/constants/colors.dart';
import 'package:flutter/material.dart';

class RoadmapNode extends StatelessWidget {
  const RoadmapNode({
    super.key,
    required this.item,
    required this.index,
    required this.dark,
    required this.onTap,
  });

  final RoadmapItem item;
  final int index;
  final bool dark;
  final VoidCallback onTap;

  bool get isLocked => item.status == RoadmapStatus.locked;

  @override
  Widget build(BuildContext context) {
    final avatarOnRight = RoadmapLayout.isAvatarOnRight(index);
    final accent = isLocked ? Ccolors.grey : Ccolors.primary;

    final info = Expanded(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: avatarOnRight ? CrossAxisAlignment.end : CrossAxisAlignment.start,
      children: [
        Text(
          '${item.sequence}. ${item.name}',
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          textAlign: avatarOnRight ? TextAlign.end : TextAlign.start,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: isLocked ? Ccolors.darkGrey : accent,
            fontWeight: FontWeight.bold
          ),
        ),
        const SizedBox(height: 6,),
        Text(
          item.description ?? 'Belum ada deskripsi',
          maxLines: 3,
          overflow: TextOverflow.ellipsis,
          textAlign: avatarOnRight ? TextAlign.end : TextAlign.start,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color:dark ? Ccolors.white : Ccolors.darkGrey,
          ),
        ),
      ],
      )
    );
    final avatar = NodeAvatar(item: item, accent: accent);
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Padding(padding:EdgeInsetsGeometry.symmetric(horizontal: RoadmapLayout.sidePadding),
      child: Row(
        children: avatarOnRight 
        ? [info, const SizedBox(width: 12), avatar] 
        : [avatar, const SizedBox(width: 12,),info],
      ),),
    );
  }
}
