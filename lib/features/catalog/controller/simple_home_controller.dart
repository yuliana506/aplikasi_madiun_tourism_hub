import 'package:get/get_instance/get_instance.dart';
import 'package:get/state_manager.dart';

class HomeController extends GetxController {
  static HomeController get instance => Get.find();

  final caraouselCurrentIndex = 0.obs;

  void updatePageIndicator(index) {
    caraouselCurrentIndex.value = index;
  }

}