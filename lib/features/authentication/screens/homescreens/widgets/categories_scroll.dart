
import 'package:aplikasi_magang/features/authentication/screens/homescreens/widgets/categories_widgets.dart';
import 'package:aplikasi_magang/util/constants/text_string.dart';
import 'package:flutter/material.dart';

class CcategoriesScroll extends StatelessWidget {
  const CcategoriesScroll({
    super.key,
    required this.selectedIndex,
  });

  final int selectedIndex;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 50,
      child: ListView.builder(
        shrinkWrap: true,
        itemCount: 6,
        scrollDirection: Axis.horizontal,
        itemBuilder: (_, index) {
          return CcategoriesWidgets(
            title: Ctext.categoriesText,
            isSelected: selectedIndex == index,);
        },
      ),
    );
  }
}
