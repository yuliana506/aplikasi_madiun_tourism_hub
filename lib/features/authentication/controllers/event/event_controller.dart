
import 'package:aplikasi_magang/common/widgets/loader/loaders.dart';
import 'package:aplikasi_magang/data/models/events/event_models.dart';
import 'package:aplikasi_magang/data/repositories/event/event_repository.dart';
import 'package:get/get_instance/get_instance.dart';
import 'package:get/state_manager.dart';



class EventController extends GetxController {
  static EventController get instance =>Get.find();

  final EventRepository _repo = EventRepository();

  final events =<EventModel>[].obs;
  final RxBool isLoading =true.obs;
  final RxBool isExpanded = false.obs;
  var expandedEventId = ''.obs;

  get image => null;


  @override
  void onInit() {
    super.onInit();
    fetchEvents();
  }

  Future<void> fetchEvents() async {
    try {
      isLoading.value = true;
      final json = await _repo.fetchEvents();
      if (json['success']== true) {
        final List<dynamic> data = json['data']['data'];
        events.assignAll(data.map((item) => EventModel.fromJson(item)).toList());
        
      } else{
        throw Exception(json['message']?? 'Gagal memuat data event');
      }
    } catch (e) {
      CLoaders.erorrSnackBar(title: 'Oh Snap', message: e.toString());
    } finally{
      isLoading.value = false;
    }
  }

  void toggleExpand(String id) {
    if (expandedEventId.value == id) {
      expandedEventId.value = '';
    }else {
      expandedEventId.value = id;
    }
    
  }

  
}