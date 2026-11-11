import 'package:aplikasi_magang/features/authentication/controllers/unity_controller/unity_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_embed_unity/flutter_embed_unity.dart';
import 'package:get/get.dart';
import 'package:permission_handler/permission_handler.dart';

class UnityARPage extends GetView<UnityController> {
  const UnityARPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Get.put(UnityController());

    return Scaffold(
      appBar: AppBar(
        title: const Text('AR Camera View'),
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }

        if (controller.cameraStatus.value.isGranted) {
          return  EmbedUnity(
            onMessageFromUnity: (String message){
              print('Message from Unity: $message');
            },
          );
        }

        if (controller.cameraStatus.value.isPermanentlyDenied) {
          return _buildDeniedWidget(
            message: 'Akses kamera ditolak secara permanen. Silakan aktifkan izin kamera melalui Pengaturan aplikasi.',
            buttonText: 'Buka Pengaturan',
            onPressed: () => controller.openSettings(),
          );
        }

        return _buildDeniedWidget(
          message: 'Aplikasi membutuhkan akses kamera untuk menampilkan fitur AR.',
          buttonText: 'Izinkan Kamera',
          onPressed: () => controller.requestCameraPermission(),
        );
      }),
    );
  }

  Widget _buildDeniedWidget({
    required String message,
    required String buttonText,
    required VoidCallback onPressed,
  }) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.camera_alt_outlined,
              size: 64,
              color: Colors.grey,
            ),
            const SizedBox(height: 16),
            Text(
              message,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: onPressed,
              child: Text(buttonText),
            ),
          ],
        ),
      ),
    );
  }
}