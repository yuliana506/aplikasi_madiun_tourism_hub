import 'package:aplikasi_magang/features/authentication/screens/login/login_screens.dart';
import 'package:aplikasi_magang/features/authentication/screens/screens.onboarding/onboarding.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:get/instance_manager.dart';
import 'package:get/state_manager.dart';
import 'package:get_storage/get_storage.dart';

class AuthenticationRepository extends GetxController {
  static AuthenticationRepository get instance => Get.find();


  // variabless
  final deviceStorage= GetStorage();

  // called from main.dart an app launch
  @override
  void onReady() {
    super.onReady();
    FlutterNativeSplash.remove();
    screenRedirect();
  }

  // function to show Relevant Screen
  screenRedirect() async {
    deviceStorage.writeIfNull('IsFirstTime', true);
    if (kDebugMode){
      print('============= Get storage repo ============');
      print(deviceStorage.read('IsFirstTime'));
    }
    //local storage
    deviceStorage.read('IsFirstTime') != true ? Get.offAll(() => 
    LoginScreens()): Get.offAll(const Onboarding());
  }

}