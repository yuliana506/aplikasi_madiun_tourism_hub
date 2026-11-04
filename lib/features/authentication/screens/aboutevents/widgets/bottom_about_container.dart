
import 'package:aplikasi_magang/data/models/events/event_models.dart';
import 'package:aplikasi_magang/features/authentication/screens/aboutevents/widgets/button_about.dart';
import 'package:aplikasi_magang/util/helpers/helper.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class bottom_back extends StatelessWidget {
  const bottom_back({
    super.key,
     required this.event,
  });

  final EventModel event;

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
            child: CaboutEvent(onTap: () => Get.back()),
          ),
        ),
      ),
    );
  }
}
