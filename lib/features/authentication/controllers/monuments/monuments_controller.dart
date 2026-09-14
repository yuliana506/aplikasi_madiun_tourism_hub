import 'package:aplikasi_magang/common/widgets/loader/loaders.dart';
import 'package:aplikasi_magang/data/models/monument/monument_model.dart';
import 'package:aplikasi_magang/data/repositories/monument/monument_repository.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class MonumentsController extends GetxController {
  static MonumentsController get instance => Get.find();

  final MonumentRepository _repo = MonumentRepository();

  final monuments = <MonumentModel>[].obs;
  final markers = <Marker>{}.obs;
  final RxBool isLoading = true.obs;

  final LatLng madiunCenter = const LatLng(-7.6298, 111.5239);
  GoogleMapController? mapController;

  @override
  void onInit() {
    super.onInit();
    fetchMonuments();
  }

  Future<void> fetchMonuments() async {
    try {
      isLoading.value = true;
      final json = await _repo.fetchMonuments();

      if (json['success'] == true) {
        final List<dynamic> data = json['data'];
        monuments.assignAll(
          data.map((item) => MonumentModel.fromJson(item)).toList(),
        );
        _generateMarkers();
      } else {
        throw Exception(json['message'] ?? 'Gagal memuat data monument');
      }
    } catch (e) {
      CLoaders.erorrSnackBar(title: 'Oh snap', message: e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  void _generateMarkers() {
    final Set<Marker> newMarkers = {};
    for (var monument in monuments) {
      if (monument.latitude == null || monument.longitude == null) continue;
      newMarkers.add(
        Marker(
          markerId: MarkerId(monument.id.toString()),
          position: LatLng(monument.latitude!, monument.longitude!),
          infoWindow: InfoWindow(title: monument.name),
          // onTap: ()=> submitReview(),
        ),
      );
    }
    markers.assignAll(newMarkers);
  }

  Future<void> submitReview({required int monumentId, int? rating,required bool isLiked, required String comment }) async {
   
      final json = await _repo.postReview(
        monumentId: monumentId,
        rating: rating,
        isLiked: isLiked, 
        comment: comment,
        
      );

      if (json['success'] != true) {
        throw Exception(json['message']?? 'Gagal mengirim ulasan');
      }

     
  }
}
