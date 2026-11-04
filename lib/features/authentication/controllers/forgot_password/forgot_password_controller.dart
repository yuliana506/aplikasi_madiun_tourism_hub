import 'dart:async';
import 'dart:convert';
import 'package:aplikasi_magang/common/widgets/loader/loaders.dart';
import 'package:aplikasi_magang/features/authentication/screens/login/login_screens.dart';
import 'package:aplikasi_magang/features/authentication/screens/otpscreens/otp_screens.dart';
import 'package:aplikasi_magang/features/authentication/screens/resetpassword/reset_screens.dart';
import 'package:aplikasi_magang/util/API/api_endpoint.dart';
import 'package:aplikasi_magang/util/connection/network_manager.dart';
import 'package:aplikasi_magang/util/constants/image_strings.dart';
import 'package:aplikasi_magang/util/popups/full_screens_loader.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class ForgotPasswordController extends GetxController {
  static ForgotPasswordController get instance => Get.find();


  final hiddePassword = true.obs;
  final resendSeconds = 0.obs;
  final email = TextEditingController();
  final otpControllers = List.generate(6, (_) => TextEditingController());
  final otpFocusNodes = List.generate(6, (_) => FocusNode());
  final newPassword = TextEditingController();
  String get otpCode => otpControllers.map((c) => c.text).join();

  final confirmPassword = TextEditingController();

  GlobalKey<FormState> forgotFormKey = GlobalKey<FormState>();
  GlobalKey<FormState> otpFormKey = GlobalKey<FormState>();
  GlobalKey<FormState> resetFormKey = GlobalKey<FormState>();

  final _headers = {
    'Content-Type' : 'application/json',
    'Accept': 'application/json'
  };

  Timer? _timer;
  String _email = '';
  String _otp = '';


  void onOtpChanged(int index, String value) {
  if (value.isNotEmpty && index < 5) {
    otpFocusNodes[index + 1].requestFocus(); // maju
  } else if (value.isEmpty && index > 0) {
    otpFocusNodes[index - 1].requestFocus(); // mundur saat dihapus
  }
}

  //  send otp 
  Future<void>  sendOtp({bool isResend = false}) async {
    bool loaderOpen = false;
    try {
      if (!isResend && !forgotFormKey.currentState!.validate()) return;
      final isConnected = await NetworkManager.instance.isConnected();
      if (!isConnected) {
        CLoaders.warningSnackbar(
          title: 'No internet Connection',
          message: 'please check your internet connection and try again');
          return;
      }

      CfullScreenloader.openLoadingDialog(
        'we are sending the OTP code', Cimage.animateLoader );
        loaderOpen = true;

        final emailInput = isResend ? _email : email.text.trim();
        final json = await _post(
          ApiEndpoint.auth.forgotPassword, {'email' : emailInput }
        );

        _email = emailInput;
        _startResendTimer();

        CfullScreenloader.stopLoading();
        loaderOpen = false;

        CLoaders.successSnackBar(
          title: 'OtP terkirim',
          message: json['message'] ?? 'Cek email kamu untuk kode OTP');

          if (!isResend) Get.to(()=> const OtpScreens());
    } catch (e) {

      CLoaders.erorrSnackBar(title:  'Oh snap', message: _cleanError(e));
      
    }finally {
      if (loaderOpen) CfullScreenloader.stopLoading();
    }
    
  }

  // verifikasi OTP

  Future<void> verifyOtp() async {
  bool loaderOpen = false;
  try {
    final code = otpCode;
    if (code.length != 6) {
      CLoaders.warningSnackbar(
          title: 'OTP belum lengkap',
          message: 'Masukkan 6 digit kode OTP dari email kamu');
      return;
    }

    final isConnected = await NetworkManager.instance.isConnected();
    if (!isConnected) {
      CLoaders.warningSnackbar(
          title: 'No internet Connction',
          message: 'please check your internet connection and try again');
      return;
    }

    CfullScreenloader.openLoadingDialog(
        'Verifying your OTP code', Cimage.animateLoader);
    loaderOpen = true;

    await _post(ApiEndpoint.auth.verifyOtp, {'email': _email, 'otp': code});

    _otp = code;

    CfullScreenloader.stopLoading();
    loaderOpen = false;

    Get.to(() => const ResetScreens());
  } catch (e) {
    CLoaders.erorrSnackBar(title: 'Oh snap', message: _cleanError(e));
  } finally {
    if (loaderOpen) CfullScreenloader.stopLoading();
  }
}
  // reset password
  Future<void> resetPassword() async {
    bool loaderOpen = false;
    try {
      if (!resetFormKey.currentState!.validate()) return;

      if (newPassword.text != confirmPassword.text) {
        CLoaders.warningSnackbar(title: 'password doesnt match', 
        message: 'confirm password must be same with new password');
        return;
      } 

      final isConnected = await NetworkManager.instance.isConnected();
      if (!isConnected) {
        CLoaders.warningSnackbar(
          title: 'No internet Connection',
          message: 'please check your internet connection and try again' );
          return;
      }

      CfullScreenloader.openLoadingDialog(
        'we are updating your password', Cimage.animateLoader);
        loaderOpen = true;

        final json = await _post(ApiEndpoint.auth.resetPassword, {
          'email':_email,
          'otp':_otp,
          'password':newPassword.text.trim()
        });

        CfullScreenloader.stopLoading();
        loaderOpen = false;

        CLoaders.successSnackBar(
          title: 'Done',
          message: json['message'] ?? 'Password success change');

          _clearAll();
          Get.offAll(() => const LoginScreens());
    } catch (e) {
      CLoaders.erorrSnackBar(title: 'Oh snap', message: _cleanError(e));
    } finally {
      if (loaderOpen) {
        CfullScreenloader.stopLoading();
      }
    }
  }
  


  // ---------- Helper ----------
  // POST ke API. Melempar Exception kalau gagal.
  Future<Map<String, dynamic>> _post(
      String path, Map<String, dynamic> body) async {
    final url = Uri.parse(ApiEndpoint.baseUrl + path);
    final http.Response response = await http
        .post(url, body: jsonEncode(body), headers: _headers)
        .timeout(const Duration(seconds: 20));

    final Map<String, dynamic> json = jsonDecode(response.body);

    if (response.statusCode >= 200 &&
        response.statusCode < 300 &&
        json['success'] == true) {
      return json;
    }

    // Pesan error validasi Laravel ada di json['data']
    final data = json['data'];
    if (data is Map && data.isNotEmpty) {
      final first = data.values.first;
      if (first is List && first.isNotEmpty) {
        throw Exception(first.first.toString());
      }
    }
    throw Exception(json['message'] ?? 'Unknown error occurred');
  }

  String _cleanError(Object e) => e.toString().replaceFirst('Exception: ', '');

  void _startResendTimer() {
    _timer?.cancel();
    resendSeconds.value = 60;
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (resendSeconds.value <= 1) {
        resendSeconds.value = 0;
        t.cancel();
      } else {
        resendSeconds.value--;
      }
    });
  }

  void _clearAll() {
    email.clear();
    for (final c in otpControllers) { c.clear(); }
    newPassword.clear();
    confirmPassword.clear();
    _email = '';
    _otp = '';
    _timer?.cancel();
    resendSeconds.value = 0;
  }

  @override
  void onClose() {
    _timer?.cancel();
    email.dispose();
    for (final c in otpControllers) { c.dispose(); }
    for (final f in otpFocusNodes) { f.dispose(); }
    newPassword.dispose();
    confirmPassword.dispose();
    super.onClose();
  }

}

