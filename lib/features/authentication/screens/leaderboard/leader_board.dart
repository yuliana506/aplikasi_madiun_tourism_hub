import 'package:aplikasi_magang/util/constants/colors.dart';
import 'package:aplikasi_magang/util/constants/image_strings.dart';
import 'package:aplikasi_magang/util/constants/text_string.dart';
import 'package:aplikasi_magang/util/helpers/helper.dart';
import 'package:flutter/material.dart';

class LeaderBoard extends StatelessWidget {
  const LeaderBoard({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = ChelperDictionary.isDarkMode(context);
    return Scaffold(
      body: Container(
        height: MediaQuery.of(context).size.height,
        width: MediaQuery.of(context).size.width,
        decoration: BoxDecoration(color: dark ? Ccolors.dark : Colors.white),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(Cimage.leaderboardImage),
              const SizedBox(height: 2),
              Text(
                Ctext.titleleader,
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  color: dark ? Colors.white : Ccolors.textPrimary,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                Ctext.titleleadercaption,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: dark ? Colors.white : Ccolors.textPrimary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
