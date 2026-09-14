
import 'package:aplikasi_magang/data/models/monument/monument_model.dart';
import 'package:aplikasi_magang/features/authentication/controllers/monuments/monuments_controller.dart';
import 'package:aplikasi_magang/features/authentication/screens/aboutscreens/about_screens.dart';
import 'package:aplikasi_magang/features/authentication/screens/homescreens/widgets/catalog_container.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';

class CcatalogMonument extends StatelessWidget {
  const CcatalogMonument({
    super.key,
    required this.monumentController, required this.monument,
  });

  final MonumentsController monumentController;
  final MonumentModel monument;

  @override
  Widget build(BuildContext context) {
    return CcatalogContainer(
          name: monument.name,
          monuments: monumentController.monuments.toList(),
          imageUrl: monument.imageUrl ?? '',
          onTap: () =>
              Get.to(() => AboutScreens(monuments: monument)),
          rating: monument.averageRating ?? 0,
          totalLikes: monument.totalLikes ?? 0,
        );
      }
    
  }
