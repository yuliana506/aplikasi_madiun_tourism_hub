import 'package:aplikasi_magang/common/widgets/loader/loaders.dart';
import 'package:aplikasi_magang/data/models/roadmapmodel/roadmap_item.dart';
import 'package:aplikasi_magang/features/authentication/controllers/monuments/monuments_controller.dart';
import 'package:aplikasi_magang/features/authentication/screens/aboutscreens/about_screens.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/root/parse_route.dart';
import 'package:get/route_manager.dart';

void onNodeTap(RoadmapItem item){
  if (item.status == RoadmapStatus.locked) {
    CLoaders.erorrSnackBar(title: 'Masih terkunci',
    message: 'Selesaikan monumen sebelumnya terlebih dahulu'
    );
    return;
  }

  
final monument = Get.find<MonumentsController>()
      .monuments
      .firstWhereOrNull((m) => m.id == item.id);

      if (monument == null) {
        CLoaders.erorrSnackBar(title: 'OhSnap', message: 'Data tidak ditemukan');
      return;

      }

      Get.to(()=>AboutScreens(monuments: monument));
}