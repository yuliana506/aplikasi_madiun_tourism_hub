
import 'package:aplikasi_magang/features/authentication/controllers/unity_controller/ar_view_page.dart';
import 'package:aplikasi_magang/features/authentication/screens/fiturAr/ar_scanner_page.dart';
import 'package:aplikasi_magang/util/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';

class Car_button extends StatelessWidget {
  const Car_button({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: ()=> Get.to(()=> ArViewPage()),
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Ccolors.primary, Color(0xFF95DE64)],
          ),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Stack(
          children: [
            Row(
              children: [
                Spacer(),
                Image.asset(
                  'assets/catalog/button_ar_asset.png',
                  fit: BoxFit.cover,
                ),
              ],
            ),
      
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 15,
                vertical: 10,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Mulai Petualangan AR 3D!',
                    style: Theme.of(context).textTheme.titleLarge!
                        .copyWith(color: Ccolors.accent),
                  ),
                  Row(
                    children: [
                      Text(
                        'Cobain sekarang juga',
                        style: Theme.of(context).textTheme.labelSmall!
                            .copyWith(
                              color: Ccolors.accent,
                              fontSize: 13,
                              fontWeight: FontWeight.normal,
                            ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
