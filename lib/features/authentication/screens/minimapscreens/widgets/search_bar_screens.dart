import 'package:aplikasi_magang/features/authentication/controllers/minimaps/minimaps_controller.dart';
import 'package:aplikasi_magang/util/constants/colors.dart';
import 'package:flutter/material.dart';

class MiniSearchBar extends StatelessWidget {
  const MiniSearchBar({super.key, required this.controller});
  final MinimapsController controller;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Ccolors.primary, width: 1),
        color: Ccolors.accent,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
            color: Ccolors.secondary,
            blurRadius: 5,
            offset: Offset.zero,
          ),
        ],
      ),
      child: TextField(
        onChanged: controller.onSearchChanged,
        decoration: const InputDecoration(
          hintText: 'Cari monumen...',
          hintStyle: TextStyle(color: Ccolors.primary),
          prefixIcon: Icon(Icons.search, color: Ccolors.primary),
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(vertical: 11, horizontal: 12),
        ),
      ),
    );
  }
}
