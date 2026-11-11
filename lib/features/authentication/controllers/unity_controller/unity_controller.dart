import 'package:get/state_manager.dart';
import 'package:permission_handler/permission_handler.dart';

class UnityController extends GetxController {
  Rx<PermissionStatus> cameraStatus = PermissionStatus.denied.obs;
  RxBool isLoading = true.obs;
  @override
  void onInit() {
    super.onInit();
    initCameraPermission();
  }

  Future<void> initCameraPermission() async {
    try {
      isLoading.value = true;
      var status = await Permission.camera.status;

      // Jika belum diizinkan dan belum ditolak permanen, minta izin
      if (!status.isGranted && !status.isPermanentlyDenied) {
        status = await Permission.camera.request();
      }

      cameraStatus.value = status;
    } catch (e) {
      print('Error checking camera permission: $e');
    } finally {
      // Dipastikan berjalan paling akhir untuk menghentikan loading
      isLoading.value = false;
    }
  }
  
  // Future<void> checkCameraPermission() async {
  //   var status = await Permission.camera.status;
  //   if (!status.isGranted) {
  //     await Permission.camera.request();
  //   }
  // }

  Future<void> requestCameraPermission() async {
    final status = await Permission.camera.request();
    cameraStatus.value = status;
  }

  Future<void> openSettings()  async{
    await openAppSettings();
  }
}