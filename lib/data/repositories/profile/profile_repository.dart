import 'dart:convert';
import 'dart:io';

import 'package:aplikasi_magang/util/API/api_endpoint.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class ProfileRepository {
    static const _timeoutDuration = Duration(seconds: 20);
  Future<String> _getToken() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('token');
    if (token == null) throw Exception('Sesi login tidak ditemukan, silakan login ulang');
    return token;
  }

  Map<String, String> _authHeaders(String token, {bool isJson = true}) {
    return {
      'Accept': 'application/json',
      'Authorization': 'Bearer $token',
      if (isJson) 'Content-Type': 'application/json',
    };
  }
   Never _throwTimeout() {
    throw Exception('Koneksi timeout, periksa jaringan kamu dan coba lagi');
  }
  // Helper untuk memproses HTTP Response dengan aman
  Map<String, dynamic> _processResponse(http.Response response) {
    try {
      final body = jsonDecode(response.body);
      if (response.statusCode >= 200 && response.statusCode < 300) {
        return body;
      } else {
        // Ambil pesan error dari backend jika ada
        final message = body['message'] ?? 'Terjadi kesalahan (Code: ${response.statusCode})';
        throw Exception(message);
      }
    } on FormatException {
      throw Exception('Format respon server tidak valid (${response.statusCode})');
    }
  }

  Future<Map<String, dynamic>> fetchProfile() async {
    final token = await _getToken();
    final url = Uri.parse(ApiEndpoint.baseUrl + ApiEndpoint.user.profile);
    final response = await http
    .get(url, headers: _authHeaders(token, isJson: false))
    .timeout(_timeoutDuration, onTimeout: _throwTimeout);
    return _processResponse(response);
  }

  Future<Map<String, dynamic>> updateProfile({
    required String firstName,
    required String lastName,
    required String email,
    required String phoneNumber,
  }) async {
    final token = await _getToken();
    final url = Uri.parse(ApiEndpoint.baseUrl + ApiEndpoint.user.profile);
    final response = await http.put(
      url,
      headers: _authHeaders(token),
      body: jsonEncode({
        'first_name': firstName,
        'last_name': lastName,
        'email': email,
        'phone_number': phoneNumber,
      }),)
    .timeout(_timeoutDuration, onTimeout: _throwTimeout);
    return _processResponse(response);
  }

  Future<Map<String, dynamic>> uploadPhoto(File imageFile) async {
    final token = await _getToken();
    final url = Uri.parse(ApiEndpoint.baseUrl + ApiEndpoint.user.uploadPhoto);
    final request = http.MultipartRequest('POST', url);
    request.headers.addAll(_authHeaders(token, isJson: false));
    request.files.add(await http.MultipartFile.fromPath('photo', imageFile.path));

     final streamedResponse = await request.send().timeout(
          _timeoutDuration,
          onTimeout: _throwTimeout,
        );
    final response = await http.Response.fromStream(streamedResponse);
    return jsonDecode(response.body);
  }
}