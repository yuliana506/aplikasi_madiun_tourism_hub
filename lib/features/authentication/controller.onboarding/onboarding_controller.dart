import 'package:aplikasi_magang/features/authentication/screens/login/login_screens.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class OnBoardingController extends GetxController {
  static OnBoardingController get instance => Get.find();

  // variable
  final pageController =PageController();
  RxInt currentPageIndex = 0.obs;
  // Update current index when page scroll
  void updatePageIndicator(index) => currentPageIndex.value = index;

  // Jump to the spesific dot selected page
  void dotNavigatonClick(index){
    currentPageIndex.value = index;
    pageController.jumpToPage(index);
  }

  // update Current index & jump to next page
  void nextpage(){
    if (currentPageIndex.value == 2) {
      final storage = GetStorage();
      if (kDebugMode){
      print('============= Get storage next button ============');
      print(storage.read('IsFirstTime'));
    }
      storage.write('IsFirstTime', false);
      if (kDebugMode){
      print('============= Get storage next button ============');
      print(storage.read('IsFirstTime'));
    }

      Get.offAll(()=> LoginScreens());
    } else {
      int page = currentPageIndex.value + 1;
      pageController.jumpToPage(page);

    }
  }

  // Update Current index & jump to the last Page
  void skipPage(){
    currentPageIndex.value =2;
    pageController.jumpToPage(2);
  }
  
}