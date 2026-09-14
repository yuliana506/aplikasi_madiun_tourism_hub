
import 'package:aplikasi_magang/common/widgets/profileimagepict/profile_image_pict.dart';
import 'package:aplikasi_magang/util/constants/colors.dart';
import 'package:aplikasi_magang/util/constants/text_string.dart';
import 'package:aplikasi_magang/util/theme/custom_theme.dart/custom_theme.dart';
import 'package:flutter/material.dart';

class CappBarHome extends StatelessWidget {
  const CappBarHome({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return CappBar(
      title: Column(
        children: [
          Text(
            Ctext.appBarTitle,
            style: Theme.of(
              context,
            ).textTheme.headlineMedium!.apply(color: Ccolors.darkGrey),
          ),
        ],
      ),
      actions: [
        CprofileImagePict(onPressed: () {  },),
      ],
    );
  }
}
