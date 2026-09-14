import 'package:aplikasi_magang/features/authentication/screens/account/account_screens.dart';
import 'package:aplikasi_magang/features/authentication/screens/eventscreens/event_screens.dart';
import 'package:aplikasi_magang/features/authentication/screens/homescreens/home_screen.dart';
import 'package:aplikasi_magang/features/authentication/screens/minimapscreens/minimaps_screens.dart';
import 'package:aplikasi_magang/util/constants/colors.dart';
import 'package:aplikasi_magang/util/helpers/helper.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BottomNavigation extends StatelessWidget {
  const BottomNavigation({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(NavigationController());
    final dark = ChelperDictionary.isDarkMode(context);
    return Scaffold(
      bottomNavigationBar: Obx(
        () => SafeArea(
          child: SizedBox(
            height: 80,

            child: BottomNavigationBar(
              elevation: 0,
              type: BottomNavigationBarType.fixed,
              currentIndex: controller.selectedIndex.value,
              selectedItemColor: Ccolors.primary,
              showUnselectedLabels: true,
              unselectedItemColor: Ccolors.grey,
              backgroundColor: dark ? Ccolors.black : Colors.white,
              selectedLabelStyle: TextStyle(fontWeight: FontWeight.w600),

              onTap: (index) => controller.selectedIndex.value = index,
              items: [
                BottomNavigationBarItem(
                  icon: Icon(Icons.home_outlined),
                  activeIcon: Icon(Icons.home_filled),
                  label: 'Home',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.event_available_outlined),
                  activeIcon: Icon(Icons.event_available_rounded),
                  label: 'Events',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.map_outlined),
                  activeIcon: Icon(Icons.map),
                  label: 'Maps',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.person_2_outlined),
                  activeIcon: Icon(Icons.person_2),
                  label: 'Profile',
                ),
              ],
            ),
          ),
        ),
      ),
      body: Obx(() => controller.screens[controller.selectedIndex.value]),
    );
  }
}

class NavigationController extends GetxController {
  final Rx<int> selectedIndex = 0.obs;
  final screens = [
    const HomeScreen(),
    const EventScreens(),
    const MinimapsScreens(),
    const AccountScreens(),
  ];
}
