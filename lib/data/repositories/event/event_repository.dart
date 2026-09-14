import 'dart:convert';

import 'package:aplikasi_magang/util/API/api_endpoint.dart';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class EventRepository {
  static const _timeoutDuration = Duration(seconds: 20);

  Future<String> _getToken() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('token');
    if (token == null) throw Exception('Sesi login tidak ditemukan, silahkan login ulang');
    return token;
    
  }

  Never _throwTimeout() {
    throw Exception('Koneksi timeout, periksa jaringan kamu dan coba lagi');
  }

  //  Future<Map<String, dynamic>> fetchEvents() async{
  //     final token = await _getToken();
  //     final url = Uri.parse(ApiEndpoint.baseUrlV1 + ApiEndpoint.event.events);
  //     final response = await http 
  //     .get(url, 
  //     headers: {
  //     'Accept': 'application/json',
  //     'Authorization': 'Bearer $token',
  //     }
  //     )
  //     .timeout(_timeoutDuration, onTimeout: _throwTimeout);
  //     return  jsonDecode(response.body);
  //   }
  Future<Map<String, dynamic>> fetchEvents() async{
    final token = await _getToken();
    final url = Uri.parse(ApiEndpoint.baseUrlV1 + ApiEndpoint.event.events);
    final response = await http 
    .get(url, 
    headers: {
    'Accept': 'application/json',
    'Authorization': 'Bearer $token',
    }
    )
    .timeout(_timeoutDuration, onTimeout: _throwTimeout);

    debugPrint('URL dipanggil: $url');           // <-- tambahkan ini
    debugPrint('Response mentah: ${response.body}'); // <-- tambahkan ini

    return  jsonDecode(response.body);
  }
}