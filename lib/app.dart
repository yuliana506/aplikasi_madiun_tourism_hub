import 'package:aplikasi_magang/bindings/general_bindings.dart';
import 'package:aplikasi_magang/features/authentication/screens/login/login_screens.dart';
import 'package:aplikasi_magang/features/authentication/screens/screens.onboarding/onboarding.dart';
import 'package:aplikasi_magang/util/theme/theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // 1. Baca data dari storage
    final deviceStorage = GetStorage();
    // Jika belum pernah diset, default-nya adalah true (artinya pertama kali buka)
    final bool isFirstTime = deviceStorage.read('IsFirstTime') ?? true;
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.system,
      theme: CthemeApp.lightTheme,
      darkTheme: CthemeApp.darkTheme,
      initialBinding: GeneralBindings(),
      home: isFirstTime ? const Onboarding() :  LoginScreens(),
    );
  }
}
