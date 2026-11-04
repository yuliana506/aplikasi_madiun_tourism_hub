import 'package:aplikasi_magang/data/models/roadmapmodel/roadmap_item.dart';
import 'package:aplikasi_magang/features/authentication/screens/roadmapscreens/widgets/placholder.dart';
import 'package:aplikasi_magang/features/authentication/screens/roadmapscreens/widgets/roadmap_path_painter.dart';
import 'package:aplikasi_magang/features/authentication/screens/roadmapscreens/widgets/status_badge.dart';
import 'package:flutter/material.dart';

class NodeAvatar extends StatelessWidget {
  const NodeAvatar({super.key, required this.item, required this.accent});

  final RoadmapItem item;
  final Color accent;

  static const greyscale = ColorFilter.matrix(<double>[
    0.2126, 0.7152, 0.0722, 0, 0,
    0.2126, 0.7152, 0.0722, 0, 0,
    0.2126, 0.7152, 0.0722, 0, 0,
    0, 0, 0, 1, 0,
 ] );

  @override
  Widget build(BuildContext context) {
 final isLocked = item.status == RoadmapStatus.locked;
 final imageUrl = item.imageurl ?? '';

 Widget photo = imageUrl.isNotEmpty
      ? Image.network(
        imageUrl,
        fit: BoxFit.cover,
        errorBuilder:(_, error, __){ ('[ROADMAP] gambar gagal: $imageUrl -> $error');
        return placeholder();
        }
        ,
      )
      : placeholder();

 if (isLocked) {
   photo = ColorFiltered(colorFilter: greyscale, child: photo,);
 }

    return SizedBox(
      width: RoadmapLayout.avatarSize,
      height: RoadmapLayout.avatarSize,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white,
                border: Border.all(color: accent, width: 6),
              ),
              child: ClipOval(
                child: SizedBox.expand(child: photo,),
              ),
            ),
          ),
          Positioned(
            top: -4,
            right: -4,
            child:StatusBadge(status: item.status, accent: accent),)
        ],
      ),
    );
  }
}
