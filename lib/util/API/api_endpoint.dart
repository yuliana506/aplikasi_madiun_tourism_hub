class ApiEndpoint {
  static const String host = 'http://127.0.0.1:8000'; // IP laptop, tambah :8000 jika pakai artisan serve
  static const String baseUrl = '$host/api';
  static const String baseUrlV1 = '$host/api/v1';
  // static const String baseUrl = 'http://10.0.2.2/api';
  // static const String baseUrlV1 = 'http://10.0.2.2/api/v1';
  // static const String baseUrl = 'http://127.0.0.1:8000/api';
  // static const String baseUrlV1 = 'http://127.0.0.1:8000/api/v1';

  static final AuthEndpoints auth = AuthEndpoints();
  static final UserEndpoints user = UserEndpoints();
  static final MonumentEndpoints monument = MonumentEndpoints();
  static final EventEnpoints event = EventEnpoints();
  static final ReviewEndpoints review = ReviewEndpoints();
  static final JourneyEndpoints journey = JourneyEndpoints();

}

class AuthEndpoints {
  final String register = '/register';
  final String login = '/login';
  final String logout = '/logout';
  final String forgotPassword = '/forgot-password';
  final String verifyOtp = '/verify-otp';
  final String resetPassword = '/reset-password';
  

}

class UserEndpoints {
  final String profile = '/user/profile';
  final String uploadPhoto = '/user/photo';
}

class MonumentEndpoints {
  // final String events = '/events';
  final String  monuments = '/monuments';
  String detailMonument(int id) => '/monuments/$id';
  String feedbackMonument(int id) => '/monuments/$id/feedback';
  

}

class ReviewEndpoints{
  String reviewsByMonument(int monumentId) => '/monuments/$monumentId/reviews';
  String likeReview(int reviewId) => '/reviews/$reviewId/like';
}

class EventEnpoints {
  final String events ='/events';
}


class JourneyEndpoints {
 final  String journey = '/monuments/journey';
}