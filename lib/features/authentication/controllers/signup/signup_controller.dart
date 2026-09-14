import 'dart:convert';

import 'package:aplikasi_magang/common/widgets/loader/loaders.dart';
import 'package:aplikasi_magang/features/authentication/screens/homescreens/home_screen.dart';
import 'package:aplikasi_magang/util/API/api_endpoint.dart';
import 'package:aplikasi_magang/util/connection/network_manager.dart';
import 'package:aplikasi_magang/util/constants/image_strings.dart';
import 'package:aplikasi_magang/util/popups/full_screens_loader.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SignupController extends GetxController {
  static SignupController get instance => Get.find();


  // variables
  final hiddePassword = true.obs;
  final privacyPolicy = false.obs;
  final email = TextEditingController();
  final username = TextEditingController();
  final firstname = TextEditingController();
  final lastname = TextEditingController();
  final password = TextEditingController();
  final phoneNumber = TextEditingController();
  GlobalKey<FormState> signupFormKey = GlobalKey<FormState>();
  final Future<SharedPreferences> _prefs =SharedPreferences.getInstance();

  // Signup

  Future<void> signup() async {
   try {
    // form validation
    if (!signupFormKey.currentState!.validate()) {
        return;
    }
      // Privacy Policy check
    if (!privacyPolicy.value) {
      CLoaders.warningSnackbar(title: 'Accept Privacy policy', message:  'in order to create account, you must to ead and accept the Privacy policy & Term of Use');
      return;
    }
    // check internet connectivity
    final isConnected = await NetworkManager.instance.isConnected();
    if (!isConnected) {
      CLoaders.warningSnackbar(title: 'No internet Connction',
      message: 'please check your internet connection and try again');
      return;
    }
     //  start loading
    CfullScreenloader.openLoadingDialog('We are processing your information', Cimage.fotoBanner3);
    
    var headers = {'Content-Type': 'application/json'};
    var url = Uri.parse(ApiEndpoint.baseUrl + ApiEndpoint.auth.register);
    Map<String,dynamic> body = {
      'username': username.text.trim(), 
      'firstName': firstname.text.trim(), 
      'lastName': lastname.text.trim(), 
      'email': email.text.trim(), 
      'phoneNumber': phoneNumber.text.trim(), 
      'password': password.text.trim(), 

    };

    final http.Response response = 
    await http.post(url, body: jsonEncode(body), headers:headers);

    final Map<String, dynamic> json = jsonDecode(response.body);
    if (response.statusCode == 201 && json ['success']==true) {
        var token = json['data']['token'];
        final SharedPreferences prefs = await _prefs;

        await prefs.setString('token', token);
        username.clear();
        firstname.clear();
        lastname.clear();
        email.clear();
        phoneNumber.clear();
        password.clear();
         Get.off(()=> const HomeScreen());
      } else{
       throw Exception(json['message'] ?? 'Unknown error occurred');
      }
    
   

   } catch (e) {
    // show some Generic Error to the user
     CLoaders.erorrSnackBar(title: 'Oh snap', message: e.toString());
   }finally{
    // remove loader
    CfullScreenloader.stopLoading();
   }
  }
  
}