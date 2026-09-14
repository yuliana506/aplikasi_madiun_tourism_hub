import 'package:aplikasi_magang/data/models/monument/monument_model.dart';
import 'package:aplikasi_magang/features/authentication/controllers/arrival/arrival_controller.dart';
import 'package:aplikasi_magang/util/constants/colors.dart';
import 'package:aplikasi_magang/util/constants/text_string.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';

class LikesScreens extends StatelessWidget {
  const LikesScreens({
    super.key,
    required this.monument,
    required this.controller,
  });

  final MonumentModel monument;
  final ArrivalController controller;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0XFFFFE2E0),
            Ccolors.error,
          ], // warna khusus step rating
        ),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 35, vertical: 24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                Ctext.likeTitle,
                style: Theme.of(
                  context,
                ).textTheme.headlineMedium?.copyWith(color: Ccolors.darkGrey),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 5),
              Text(
                Ctext.likeCaption,
                style: Theme.of(
                  context,
                ).textTheme.titleLarge?.copyWith(color: Ccolors.darkGrey),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              Obx(
                () => GestureDetector(
                  onTap: controller.toggleLike,
                  child: Icon(
                    controller.isLiked.value
                        ? Icons.favorite
                        : Icons.favorite_border,
                    color: Colors.red,
                    size: 80,
                  ),
                ),
              ),

              const SizedBox(height: 21),
              SizedBox(
                height: 400,
                child: Lottie.asset(
                  'assets/json/kawai_love.json',
                  fit: BoxFit.contain,
                ),
              ),

              const Spacer(),
              SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () => controller.gotoComment(),
                       
                    style: ElevatedButton.styleFrom(
                      side: BorderSide.none,
                      backgroundColor: Ccolors.warning,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ), child: Text(
                      Ctext.likebutton,
                      style:TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                    ),
                    
                  ),
                ),
              
            ],
          ),
        ),
      ),
    );
  }
}
