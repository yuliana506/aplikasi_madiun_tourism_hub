import 'package:aplikasi_magang/features/authentication/controllers/event/event_controller.dart';
import 'package:aplikasi_magang/features/authentication/controllers/login/login_controller.dart';
import 'package:aplikasi_magang/features/authentication/controllers/logout/logout_controller.dart';
import 'package:aplikasi_magang/features/authentication/controllers/minimaps/minimaps_controller.dart';
import 'package:aplikasi_magang/features/authentication/controllers/monuments/monuments_controller.dart';
import 'package:aplikasi_magang/features/authentication/controllers/profile/profile_controller.dart';
import 'package:aplikasi_magang/features/authentication/controllers/roadmap/roadmap_controller.dart';
import 'package:aplikasi_magang/features/authentication/controllers/signup/signup_controller.dart';
import 'package:aplikasi_magang/features/catalog/controller/simple_home_controller.dart';
import 'package:aplikasi_magang/util/connection/network_manager.dart';
import 'package:get/get.dart';

class GeneralBindings extends Bindings {
  @override
  void dependencies() {
    Get.put(NetworkManager());
    Get.put(HomeController());
    Get.put(LoginController());
    Get.put(SignupController());
    Get.put(ProfileController());
    Get.put(EventController());
    Get.put(MonumentsController());
    Get.put(MinimapsController());
    Get.put(LogoutController());
    Get.put(RoadmapController());
    
  }
  


}