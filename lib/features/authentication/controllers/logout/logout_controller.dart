import 'dart:convert';

import 'package:aplikasi_magang/common/widgets/loader/loaders.dart';
import 'package:aplikasi_magang/features/authentication/screens/login/login_screens.dart';
import 'package:aplikasi_magang/util/API/api_endpoint.dart';
import 'package:aplikasi_magang/util/connection/network_manager.dart';
import 'package:aplikasi_magang/util/constants/image_strings.dart';
import 'package:aplikasi_magang/util/popups/full_screens_loader.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LogoutController extends GetxController{
  static LogoutController get instance => Get.find();

  final localStorage = GetStorage();
  GlobalKey<FormState> logoutFormKey = GlobalKey<FormState>();
  final Future<SharedPreferences> _prefs = SharedPreferences.getInstance();

  Future<void> logout() async {
    try {
      final isConnected = await NetworkManager.instance.isConnected();
      if (!isConnected) {
        CLoaders.warningSnackbar(
          title: 'No internet connection',
          message: 'please check your internet'
          );
          return;
      }

      // start loading
      CfullScreenloader.openLoadingDialog(
        'Loggin you out....', Cimage.animateLoader);

        final SharedPreferences prefs = await _prefs;
        final token = prefs.getString('token');

        var headers = {
          'Content-type': 'application/json',
          'Authorization': 'Bearer $token'
        };

        var url = Uri.parse(ApiEndpoint.baseUrl + ApiEndpoint.auth.logout);

        final http.Response response = await http.post(url, headers: headers);

        final Map<String, dynamic> json = jsonDecode(response.body);

        CfullScreenloader.stopLoading();

        if (response.statusCode == 200 && json['success'] == true ) {
          await prefs.remove('token');
          localStorage.erase();

          Get.offAll(() => LoginScreens());
          CLoaders.successSnackBar(title: 
          'Logout berhasil', message: json['message'] ?? '');
        } else {
          throw Exception(json['message'] ?? 'Logout gagal');
        }


    } catch (e) {
      CfullScreenloader.stopLoading();
      CLoaders.erorrSnackBar(title: 'Oh Snap', message: e.toString());
    }
    
  }
}