import 'package:aplikasi_magang/common/widgets/loader/loaders.dart';
import 'package:aplikasi_magang/data/models/reviewmodel/review_model.dart';
import 'package:aplikasi_magang/data/services/review%20services/review_services.dart';
import 'package:get/get.dart';

class ReviewController extends GetxController {
  final ReviewService _service = ReviewService();

  final int monumentId;
  
  final RxList<Review> reviews = <Review>[].obs;
  final RxBool isLoading = false.obs;
  final RxnString errorMessage = RxnString();

  ReviewController({required this.monumentId});
  

  @override
  void onInit() {
    // TODO: implement onInit
    fetchReviews();
  }

  Future<void> fetchReviews() async {
    isLoading.value = true;
    errorMessage.value = null;
    

    try {
      final result = await _service.getReviews(monumentId);
      reviews.assignAll(result);
    } catch (e) {
      errorMessage.value = 'Gagal memuat komentar';
    }finally {
      isLoading.value = false;
    }
  }

  Review? get firstReview => reviews.isNotEmpty ? reviews.first :null;

  Future<void> toggleLike(Review review) async{
    final previousLiked = review.isLiked;
    final previousCount = review.likesCount;

    review.isLiked = !review.isLiked;
    review.likesCount += review.isLiked ? 1 : -1;
    reviews.refresh();


    try {
      final result= await _service.toggleLike(review.id);
      review.isLiked = result['liked'];
      review.likesCount = result['likes_count'];
      reviews.refresh();
    } catch (e ) {
        

      review.isLiked = previousLiked;
      review.likesCount = previousCount;
      reviews.refresh();
      CLoaders.erorrSnackBar(title: 'gagal',message:  'Tidak bisak menyukai komentar ini');
      
    }

  }
}