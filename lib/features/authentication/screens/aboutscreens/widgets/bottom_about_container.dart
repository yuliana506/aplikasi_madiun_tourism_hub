
import 'package:aplikasi_magang/data/models/monument/monument_model.dart';
import 'package:aplikasi_magang/features/authentication/screens/aboutscreens/widgets/button_about.dart';
import 'package:aplikasi_magang/features/authentication/screens/trackingscreens/tracking_screens.dart';
import 'package:aplikasi_magang/util/helpers/helper.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class bottom_about_bar extends StatelessWidget {
  const bottom_about_bar({
    super.key,
     required this.monuments,
  });

  final MonumentModel monuments;

  @override
  Widget build(BuildContext context) {
    final dark = ChelperDictionary.isDarkMode(context);
    return Container(
      height: 130,
      width: double.infinity,
      decoration: BoxDecoration(color: dark ? Colors.black : Colors.white),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 35),
        child: Align(
          alignment: Alignment.centerRight,
          child: SizedBox(
            height: 50,
            width: 161,
            child: CaboutButton(onTap: () => Get.to(
                                () => TrackingScreens(monument: monuments),
                              )),
          ),
        ),
      ),
    );
  }
}
