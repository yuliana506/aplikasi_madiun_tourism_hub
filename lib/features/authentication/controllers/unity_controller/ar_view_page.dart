import 'package:aplikasi_magang/features/authentication/controllers/unity_controller/unity_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';

class ArViewPage extends StatelessWidget {
  const ArViewPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Madiun Tourism Hub',
          style: TextStyle(
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.bold, 
          ),
        ),
        backgroundColor: Color(0xFF389E0D),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Center(
          child: ElevatedButton(
            onPressed: () {
              Get.to(() => const UnityARPage());
            },
            style: ElevatedButton.styleFrom(backgroundColor: Color(0xFF389E0D)),
            child: Text(
              'Mulai jelajah',
              style: TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }
}