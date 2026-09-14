class ApiEndpoint {
  static const String baseUrl = 'http://10.0.2.2/api';
  static const String baseUrlV1 = 'http://10.0.2.2/api/v1';

  static final AuthEndpoints auth = AuthEndpoints();
  static final UserEndpoints user = UserEndpoints();
  static final MonumentEndpoints monument = MonumentEndpoints();
  static final EventEnpoints event = EventEnpoints();
  static final ReviewEndpoints review = ReviewEndpoints();

}

class AuthEndpoints {
  final String register = '/register';
  final String login = '/login';
  final String logout = '/logout';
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