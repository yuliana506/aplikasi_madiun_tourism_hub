import 'package:aplikasi_magang/common/widgets/icons/rounded_icons.dart';
import 'package:aplikasi_magang/features/authentication/controllers/profile/profile_controller.dart';
import 'package:aplikasi_magang/features/authentication/screens/account/main%20profile/widgets/text_form_edit.dart';
import 'package:aplikasi_magang/features/authentication/screens/image%20picker/image_picker_screens.dart';
import 'package:aplikasi_magang/util/constants/colors.dart';
import 'package:aplikasi_magang/util/constants/image_strings.dart';
import 'package:aplikasi_magang/util/constants/text_string.dart';
import 'package:aplikasi_magang/util/helpers/helper.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MainProfileScreens extends StatelessWidget {
  const MainProfileScreens({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ProfileController>();
    final dark = ChelperDictionary.isDarkMode(context);

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Get.back(),
          icon: Icon(
            Icons.arrow_back_ios_new,
            color: dark ? Colors.white : Ccolors.darkGrey,
          ),
        ),
        title: Text(
          'Main profile',
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
            color: dark ? Colors.white : Ccolors.darkGrey,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 29),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // edit foto profile
            Stack(
              children: [
                Obx (()=>
                   CircleAvatar(
                     radius: 60,
                   backgroundImage: controller.photoUrl.value != null
                   ? NetworkImage(controller.photoUrl.value!)
                   : AssetImage(Cimage.profileAppBar) as ImageProvider,
                   onBackgroundImageError: controller.photoUrl.value != null 
                   ? (exception, stackTrace){
                    debugPrint('Gagal memuat foto profile : $exception');
                   }:null
                  
                  ),
                ),
                //icons pencil
                Positioned(
                  right: 0,
                  bottom: 0,
                  child: CcircularIcons(
                    icon: Icons.add,
                    color: Colors.white,
                    backgroundColor: Ccolors.primary,
                    height: 37,
                    width: 37,
                    onPressed: () => Get.to(()=> ImagePickerScreens()),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 33),
            Column(
              children: [
                CtextEditForm(
                  labelText: Ctext.textFormFieldfirstname,
                  controller: controller.firstNameController,
                  isEmptyObs: controller.isFirstNameEmpty,
                  onClearPressed: controller.clearFirstName,
                ),
              
            
            const SizedBox(height: 22),
            CtextEditForm(
              labelText: Ctext.textFormFieldlastname,
              controller: controller.lastNameController,
              isEmptyObs: controller.isLastNameEmpty,
              onClearPressed: controller.clearLastName,
            ),
            const SizedBox(height: 22),
            CtextEditForm(
              labelText: Ctext.textFormFieldemail,
              controller: controller.emailController,
              isEmptyObs: controller.isEmailEmpty,
              onClearPressed: controller.clearEmail,
            ),
            const SizedBox(height: 22),
            CtextEditForm(
              labelText: Ctext.textFormFieldphoneNumber,
              controller: controller.phoneNumberController,
              isEmptyObs: controller.isPhoneNumberEmpty,
              onClearPressed: controller.clearPhoneNumber,
            ),]
            ),

            const Spacer(),
            Padding(
              padding: const EdgeInsets.only(bottom: 40),
              child: SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () => controller.updateProfile(),
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(
                      color: dark ? Colors.white : Ccolors.buttonPrimary,
                      width: 3,
                    ),
                  ),
                  child: Text(
                    Ctext.buttontextFormField,
                    style: Theme.of(context).textTheme.headlineSmall
                        ?.copyWith(
                          color: dark ? Colors.white : Ccolors.primary,
                        ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
