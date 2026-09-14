import 'package:aplikasi_magang/util/constants/colors.dart';
import 'package:aplikasi_magang/util/constants/sizes.dart';
import 'package:aplikasi_magang/util/helpers/fiture.dart';
import 'package:aplikasi_magang/util/helpers/helper.dart';
import 'package:flutter/material.dart';

class CappBar extends StatelessWidget implements PreferredSizeWidget {
  const CappBar({
    super.key,
    this.title,
    // this.showBackArrow = true,
    // this.leadingIcon,
    this.actions,
    // this.leadingOnPressed,
  });

  final Widget? title;
  // final bool showBackArrow;
  // final IconData? leadingIcon;
  final List<Widget>? actions;
  // final VoidCallback? leadingOnPressed;

  @override
  Widget build(BuildContext context) {
    final dark = ChelperDictionary.isDarkMode(context);
    return Padding(
      padding: const EdgeInsetsGeometry.symmetric(horizontal: Csizes.md),
      child: AppBar(
        // automaticallyImplyLeading: false,
        // leading: showBackArrow
        //     ? IconButton(
        //         onPressed: () {},
        //         icon: Icon(
        //           Icons.menu,
        //           color: dark ? Ccolors.white : Ccolors.darkGrey,
        //         ),
        //       )
        //     : leadingIcon != null
        //     ? IconButton(onPressed: leadingOnPressed, icon: Icon(leadingIcon))
        //     : null,
        iconTheme: IconThemeData(color: dark ? Ccolors.white : Ccolors.black),
        title: title,
        actions: actions,
      ),
    );
  }

  @override
  // TODO: implement preferredSize
  Size get preferredSize => Size.fromHeight(CdeviceUtil.getAppBarHeight());
}
