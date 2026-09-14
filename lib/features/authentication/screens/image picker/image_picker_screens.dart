import 'dart:io';

import 'package:aplikasi_magang/features/authentication/controllers/profile/profile_controller.dart';
import 'package:aplikasi_magang/features/authentication/screens/image%20picker/widgets/image_picker_button.dart';
import 'package:aplikasi_magang/features/authentication/screens/image%20picker/widgets/set_image_screens.dart';
import 'package:aplikasi_magang/util/constants/colors.dart';
import 'package:aplikasi_magang/util/helpers/helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';

class ImagePickerScreens extends StatefulWidget {
  const ImagePickerScreens({super.key});
  static const id = 'set-photo-screen';

  @override
  State<ImagePickerScreens> createState() => _ImagePickerScreensState();
}

class _ImagePickerScreensState extends State<ImagePickerScreens> {
  File? _image;

  Future<void> _pickImage(
    ImageSource source, {
    bool isFromBottomSheet = false,
  }) async {
    try {
      final image = await ImagePicker().pickImage(source: source);
      // Jika pengguna membatalkan pemilih gambar
      if (image == null) return;
      File? img = File(image.path);
      img = await _cropImage(imageFile: img);
      // Pastikan Widget masih mounted setelah await async
      if (!mounted) return;
      setState(() {
        _image = img;
      });
      // Tutup BottomSheet hanya jika dipanggil dari BottomSheet
      if (isFromBottomSheet && Navigator.canPop(context)) {
        Navigator.of(context).pop();
      }
    } on PlatformException catch (e) {
      debugPrint('Failed to pick image: $e');
    }
  }

  Future<File?> _cropImage({required File imageFile}) async {
    CroppedFile? croppedImage = await ImageCropper().cropImage(
      sourcePath: imageFile.path,
    );
    if (croppedImage == null) return null;
    return File(croppedImage.path);
  }

  void _showSelectPhotoOptions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(25.0)),
      ),
      builder: (context) => DraggableScrollableSheet(
        initialChildSize: 0.28,
        maxChildSize: 0.4,
        minChildSize: 0.28,
        expand: false,
        builder: (context, scrollController) {
          return SingleChildScrollView(
            controller: scrollController,
            child: SetImageScreens(onTap: _pickImage),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final dark = ChelperDictionary.isDarkMode(context);
    final controller = Get.find<ProfileController>();

    return Scaffold(
      appBar: AppBar(),
      backgroundColor: dark ? Ccolors.black : Ccolors.primaryBackground,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          children: [
            // image != null
            //     ? Image.file(image!, width: 160, height: 160, fit: BoxFit.cover)
            //     : Image.asset('assets/logos/logo_app_dark.png'),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: GestureDetector(
                behavior: HitTestBehavior.translucent,
                onTap: () {
                  _showSelectPhotoOptions(context);
                },
                child: Center(
                  child: Container(
                    height: 160,
                    width: 160,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.grey.shade200,
                    ),
                    child: _image == null
                        ? Center(
                            child: const Text(
                              'No Image Selected',
                              textAlign: TextAlign.center,
                              style: TextStyle(fontSize: 12),
                            ),
                          )
                        : ClipRRect(
                            borderRadius: BorderRadius.circular(80),
                            child: Image.file(
                              _image!,
                              fit: BoxFit.cover,
                              width: 160,
                              height: 160,
                            ),
                          ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 48),
            imagePickerButton(
              textbutton: 'Pick from Gallery',
              icon: Icons.photo_size_select_actual_outlined,
              onPressed: () => _pickImage(ImageSource.gallery),
            ),
            const SizedBox(height: 2),
            imagePickerButton(
              textbutton: 'Pick from Camera',
              icon: Icons.camera_alt_outlined,
              onPressed: () =>
                  _pickImage(ImageSource.camera),
            ),
            const SizedBox(height: 24),

            // Tombol baru — cuma muncul kalau _image sudah terpilih
            if (_image != null)
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () async {
                    await controller.uploadPhoto(
                      _image!,
                    );
                  },
                  child: const Text('Simpan Foto'),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
