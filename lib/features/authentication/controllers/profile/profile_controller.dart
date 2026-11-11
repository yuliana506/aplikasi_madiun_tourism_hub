import 'dart:io';
import 'package:aplikasi_magang/common/widgets/loader/loaders.dart';
import 'package:aplikasi_magang/data/repositories/profile/profile_repository.dart';
import 'package:aplikasi_magang/util/API/api_endpoint.dart';
import 'package:aplikasi_magang/util/constants/image_strings.dart';
import 'package:aplikasi_magang/util/popups/full_screens_loader.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProfileController extends GetxController {
  static ProfileController get instance => Get.find();

  final ProfileRepository _repo = ProfileRepository();

  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneNumberController = TextEditingController();

  final isFirstNameEmpty = true.obs;
  final isLastNameEmpty = true.obs;
  final isEmailEmpty = true.obs;
  final isPhoneNumberEmpty = true.obs;
  final RxBool isLoading = false.obs;
  final Rx<String?> photoUrl = Rx<String?>(null);

  final RxString fullName = ''.obs;
  final RxString firstName = ''.obs;
  final RxString userEmail = ''.obs;
  final RxString userPhone = ''.obs;
  final RxInt visitedMonuments = 0.obs;
  final RxInt totalMonuments = 0.obs;

  bool get isJourneyCompleted => totalMonuments.value > 0 && visitedMonuments.value >= totalMonuments.value; 

  @override
  void onInit() {
    super.onInit();
    _bindEmptyListeners();
    fetchProfile();
  }

  void _bindEmptyListeners() {
    firstNameController.addListener(() => isFirstNameEmpty.value = firstNameController.text.isEmpty);
    lastNameController.addListener(() => isLastNameEmpty.value = lastNameController.text.isEmpty);
    emailController.addListener(() => isEmailEmpty.value = emailController.text.isEmpty);
    phoneNumberController.addListener(() => isPhoneNumberEmpty.value = phoneNumberController.text.isEmpty);
  }

  void clearFirstName() => firstNameController.clear();
  void clearLastName() => lastNameController.clear();
  void clearEmail() => emailController.clear();
  void clearPhoneNumber() => phoneNumberController.clear();
  // versi emulator
  // String _fixImageUrl(String url) 
  // { final fixedUrl = url.replaceFirst('127.0.0.1', '10.0.2.2');
  // return '$fixedUrl?v=${DateTime.now().millisecondsSinceEpoch}';
  // }
  // versi realdevice
  String _fixImageUrl(String url) {
  final api = Uri.parse(ApiEndpoint.baseUrl); // ganti dengan base URL API-mu
  var uri = Uri.parse(url);

  // path relatif -> jadikan absolut
  if (!uri.hasScheme) uri = api.resolve(url);

  // host lokal -> samakan dengan host API
  if (uri.host == '127.0.0.1' || uri.host == 'localhost') {
    uri = uri.replace(scheme: api.scheme, host: api.host, port: api.port);
  }

  // cache buster yang aman terhadap query yang sudah ada
  return uri.replace(queryParameters: {
    ...uri.queryParameters,
    'v': DateTime.now().millisecondsSinceEpoch.toString(),
  }).toString();
}


  Future<void> fetchProfile() async {
    try {
      isLoading.value = true;
      final json = await _repo.fetchProfile();
      if (json['success'] == true) {
        final data = json['data'];
        firstNameController.text = data['first_name'] ?? '';
        lastNameController.text = data['last_name'] ?? '';
        emailController.text = data['email'] ?? '';
        phoneNumberController.text = data['phone_number'] ?? '';
        photoUrl.value = data['photo_url'] != null ? _fixImageUrl(data['photo_url']) : null;

        final journey = data['monument_journey'];
        visitedMonuments.value = journey?['visited'] ?? 0;
        totalMonuments.value = journey?['total'] ?? 0;

        // di fetchProfile, tangani string kosong juga
        final photo = data['photo_url'];
        photoUrl.value = (photo is String && photo.isNotEmpty) ? _fixImageUrl(photo) : null;

        _updateReactiveFields();
      } else {
        throw Exception(json['message'] ?? 'Gagal mengambil data profil');
      }
    } catch (e) {
      CLoaders.erorrSnackBar(title: 'Oh Snap', message: e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> updateProfile() async {
    try {
      CfullScreenloader.openLoadingDialog('Menyimpan perubahan...', Cimage.animateLoader);
      final json = await _repo.updateProfile(
        firstName: firstNameController.text.trim(),
        lastName: lastNameController.text.trim(),
        email: emailController.text.trim(),
        phoneNumber: phoneNumberController.text.trim(),
      );
      CfullScreenloader.stopLoading();
      if (json['success'] == true) {
        _updateReactiveFields();
        CLoaders.successSnackBar(title: 'Berhasil', message: 'Profil berhasil diperbarui');
        // Get.back();
      } else {
        throw Exception(json['message'] ?? 'Gagal memperbarui profil');
      }
    } catch (e) {
      CfullScreenloader.stopLoading();
      CLoaders.erorrSnackBar(title: 'Oh Snap', message: e.toString());
    } 
  }

  Future<void> uploadPhoto(File imageFile) async {
    try {
      CfullScreenloader.openLoadingDialog('Mengunggah foto...', Cimage.animateLoader);
      final json = await _repo.uploadPhoto(imageFile);
      CfullScreenloader.stopLoading();
      if (json['success'] == true) {
        photoUrl.value = _fixImageUrl(json['data']['photo_url']);
        CLoaders.successSnackBar(title: 'Berhasil', message: 'Foto profil diperbarui');
        if (Get.key.currentState?.canPop() ?? false ) {
        Get.back();
        }
      } else {
        throw Exception(json['message'] ?? 'Gagal upload foto');
      }
    } catch (e) {
      CfullScreenloader.stopLoading();
      CLoaders.erorrSnackBar(title: 'Oh Snap', message: e.toString());
    } 
    
  }

  void _updateReactiveFields(){
    fullName.value = '${firstNameController.text.trim()} ${lastNameController.text.trim()}'.trim();
    firstName.value = firstNameController.text.trim();
    userEmail.value = emailController.text.trim();
    userPhone.value = phoneNumberController.text.trim();
  }

  @override
  void onClose() {
    firstNameController.dispose();
    lastNameController.dispose(); 
    emailController.dispose();
    phoneNumberController.dispose();
    super.onClose();
  }
}