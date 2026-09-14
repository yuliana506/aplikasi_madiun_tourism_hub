import 'dart:convert';

import 'package:aplikasi_magang/bottom_navigation.dart';
import 'package:aplikasi_magang/common/widgets/loader/loaders.dart';
import 'package:aplikasi_magang/util/API/api_endpoint.dart';
import 'package:aplikasi_magang/util/connection/network_manager.dart';
import 'package:aplikasi_magang/util/constants/image_strings.dart';
import 'package:aplikasi_magang/util/popups/full_screens_loader.dart';
import 'package:flutter/material.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:http/http.dart' as http;
import 'package:get/state_manager.dart';
import 'package:get_storage/get_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginController  extends GetxController{
  static LoginController get instance => Get.find();
  
  // variable
  final rememberMe = false.obs;
  final hidePassword = true.obs;
  final localStorage = GetStorage();
  final email = TextEditingController();
  final password = TextEditingController();
  GlobalKey<FormState> loginFormKey = GlobalKey<FormState>();
  final Future<SharedPreferences> _prefs =SharedPreferences.getInstance();

// email and password Signin
Future<void> emailandPasswordSignIn() async{
  try {
      // form validation
    if (!loginFormKey.currentState!.validate()) {
      
      CfullScreenloader.stopLoading();
      print('Validasi form gagal');
      return;
    }
     // check internet conectivity
    final isConnected = await NetworkManager.instance.isConnected();
    if (!isConnected) {
      CLoaders.warningSnackbar(title: 'no internet connection', message: 'please check your internet');
      return;
    }
    // start Loading
    CfullScreenloader.openLoadingDialog('logging you in...', Cimage.animateLoader);
   
    // Save data if Remember Me is selected
    if (rememberMe.value) {
      localStorage.write('remember_me_email', email.text.trim());
      localStorage.write('remember_me_password', password.text.trim());
    }

    
    var headers = {'Content-Type': 'application/json'};
    var url = Uri.parse(ApiEndpoint.baseUrl + ApiEndpoint.auth.login);
    Map<String,dynamic> body = {
      'email': email.text.trim(), 
      'password': password.text.trim(), 
    };

    final http.Response response = await http.post(
      url, body: jsonEncode(body), headers:headers);

    final Map<String, dynamic> json = jsonDecode(response.body);

    CfullScreenloader.stopLoading();

    if (response.statusCode == 200 && json['success'] ==true) {
        final token = json['data']['token'];
        final SharedPreferences prefs = await _prefs;
        await prefs.setString('token', token);
        
        email.clear();
        password.clear();

        Get.offAll(() => const BottomNavigation());
        //goto home
      
    }else {
      throw Exception(json['message'] ?? 'Unknown error occurred');
      }

    
  } catch (e) {
    CfullScreenloader.stopLoading();
    CLoaders.erorrSnackBar(title: 'Oh Snap', message: e.toString());
  } 
}
}