import 'dart:io';

import 'package:aplikasi_magang/features/authentication/screens/image%20picker/widgets/image_picker_button.dart';
import 'package:aplikasi_magang/features/authentication/screens/image%20picker/widgets/image_set_button.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class SetImageScreens extends StatelessWidget {
  final Function(ImageSource source) onTap;
   SetImageScreens({super.key, required this.onTap});

  File? image;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      child: Stack(
        alignment: Alignment.topCenter,
        clipBehavior: Clip.none,
        children: [
          Positioned(
            top: -12,
            child: Container(
              width: 50,
              height: 6,
              margin: const EdgeInsets.only(bottom: 20),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(2.5),
                color: Colors.grey.shade400
              ),
            )),
            const SizedBox(
              height: 20,
            ),
            Column(
              children: [
              ImageSetButton(
              textbutton: 'Browse Gallery',
              icon: Icons.photo_size_select_actual_outlined,
              onTap: () => onTap(ImageSource.gallery),
            ),
            const SizedBox(height: 2),
            imagePickerButton(
              textbutton: 'Use a camera',
              icon: Icons.camera_alt_outlined,
              onPressed: ()=>onTap(ImageSource.camera),
            ),
              ],
            )
        ],
      ),
    );
  }
}