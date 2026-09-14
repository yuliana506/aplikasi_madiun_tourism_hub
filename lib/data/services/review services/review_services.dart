import 'dart:convert';
import 'package:aplikasi_magang/data/models/reviewmodel/review_model.dart';
import 'package:aplikasi_magang/util/API/api_endpoint.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class ReviewService {
  Future<String?> get _token async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('token'); 
  }

  Future<Map<String, String>> get _headers async {
    final token = await _token;
    return {
      'Accept': 'application/json',
      'Content-Type': 'application/json',
      if (token != null) 'Authorization': 'Bearer $token',
    };
  }

  Future<List<Review>> getReviews(int monumentId, {int page = 1}) async {
    final uri = Uri.parse(
      '${ApiEndpoint.baseUrlV1}${ApiEndpoint.review.reviewsByMonument(monumentId)}?page=$page',
    );

    final response = await http.get(uri, headers: await _headers);

    if (response.statusCode != 200) {
      throw Exception(
        'Gagal memuat komentar (status: ${response.statusCode}) - ${response.body}',
      );
    }

    final body = jsonDecode(response.body);
    final List items = body['data']['data'];
    return items.map((e) => Review.fromJson(e)).toList();
  }

  Future<Map<String, dynamic>> toggleLike(int reviewId) async {
    final uri = Uri.parse(
      '${ApiEndpoint.baseUrlV1}${ApiEndpoint.review.likeReview(reviewId)}',
    );

    final headers = await _headers;

    

    final response = await http.post(uri, headers: headers);


    if (response.statusCode != 200) {
      throw Exception(
        'Gagal memproses like (status: ${response.statusCode}) - ${response.body}',
      );
    }

    final body = jsonDecode(response.body);
    return {
      'liked': body['liked'] as bool,
      'likes_count': body['likes_count'] as int,
    };
  }
}