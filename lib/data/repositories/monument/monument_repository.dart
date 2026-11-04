import 'dart:convert';
import 'dart:io';

import 'package:aplikasi_magang/util/API/api_endpoint.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;


class MonumentRepository {
  static const _timeoutDuration = Duration(seconds: 20);

  Future<String> _getToken() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('token');
    if (token == null) {
      throw Exception('Sesi login tidak ditemukan, silahkan login ulang');
    }return token;
    }

    Map<String, String> _authHeaders(String token) {
      return{
        'Accept': 'application/json',
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      };
    }

    Never _throwTimeout(){
      throw Exception('Koneksi timeout, cek jaringan anda dan coba lagi');
    }

    //menampilkan erorr 
    Map<String, dynamic> _handleRespone(http.Response response) {
      late final dynamic decoded;
      try {
        decoded = jsonDecode(response.body);
      } catch (e) {
        throw Exception('Format respons server tidak valid');
      }

      if (response.statusCode >= 200 && response.statusCode < 300) {
        if (decoded is Map<String, dynamic>) return decoded;
        throw Exception( 'Format respons server tidak valid');
      }

      final message = (decoded is Map<String, dynamic>)
            ? (decoded['message']?.toString() ?? 'Terjadi Kesalahan')
            :'Terjadi kesalahan (${response.statusCode})';
            throw Exception(message);
    }

    Future<T>  _safeRequest<T>(Future<T> Function() request)  async{
      try {
        return await request();
      } on SocketException {
        throw Exception('Tidak ada koneksi internet');
      } on http.ClientException {
        throw Exception('Gagal Terhubung ke server');
      }
      
    }

    Future<Map<String, dynamic>> fetchMonuments() async{
      return _safeRequest(() async {
      final token = await _getToken();
      final url = Uri.parse(ApiEndpoint.baseUrlV1 + ApiEndpoint.monument.monuments);
      final response = await http
      .get(url, headers: _authHeaders(token))
      .timeout(_timeoutDuration, onTimeout: _throwTimeout);
      return  _handleRespone(response);
      });
    }

    Future<Map<String, dynamic>> fetchMonumentDetail(int id) async {
      return _safeRequest(() async {
      final token = await _getToken();
      final url = Uri.parse(ApiEndpoint.baseUrlV1 + ApiEndpoint.monument.detailMonument(id));
      final response = await http
      .get(url, headers: _authHeaders(token))
      .timeout(_timeoutDuration, onTimeout: _throwTimeout);
      return _handleRespone(response);
      });
    }
    
    Future<Map<String, dynamic>> postReview({
      required int monumentId,
       int? rating,
      required bool isLiked,
      required String comment
    }) async{
      return _safeRequest(() async {
        final token = await _getToken();
        final url = Uri.parse(
          ApiEndpoint.baseUrlV1 + ApiEndpoint.monument.feedbackMonument(monumentId)
        );

        final requestBody = jsonEncode({
          'rating': rating,
          'is_liked': isLiked,
          'comment': comment
        });
        print('Request body dikirim: $requestBody');

        final response = await http
        .post(url, headers:  _authHeaders(token), body: requestBody)
        .timeout(_timeoutDuration, onTimeout: _throwTimeout);
        return _handleRespone(response);
      });
    }


    Future<Map<String, dynamic>> fecthJourney({double? latitude, double? longitude}) async
    {
      return _safeRequest(() async {
        final token = await _getToken();
        final queryParams = <String, String>{};
        if (latitude!=null) queryParams['latitude'] = latitude.toString();
        if (longitude!=null) queryParams['longitude'] = longitude.toString();

        final url = Uri.parse(ApiEndpoint.baseUrlV1 + ApiEndpoint.journey.journey).replace(
          queryParameters: queryParams.isNotEmpty? queryParams: null
        );
        // hapus nanti
        debugPrint('[ROADMAP] GET $url');
        final sw = Stopwatch()..start();
        

        final response = await http
            .get(url, headers: _authHeaders(token))
            .timeout(_timeoutDuration, onTimeout: _throwTimeout);
        debugPrint('[ROADMAP] status=${response.statusCode} dalam ${sw.elapsedMilliseconds} ms' );
        return _handleRespone(response);
      }) ;
    }
  }
