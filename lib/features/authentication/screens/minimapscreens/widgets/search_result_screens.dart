import 'package:aplikasi_magang/features/authentication/controllers/minimaps/minimaps_controller.dart';
import 'package:aplikasi_magang/util/constants/colors.dart';
import 'package:flutter/material.dart';

class SearchResultScreens extends StatelessWidget {
  const SearchResultScreens({super.key, required this.controller, required this.results});

  final MinimapsController controller;
  final List results;
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [BoxShadow(color: Colors.black, blurRadius:  8)],
      ),
      constraints: const BoxConstraints(maxHeight: 220),
      child: ListView.separated(
        shrinkWrap: true,
        itemCount: results.length,
        separatorBuilder: (_, __) => const Divider(height: 1,),
        itemBuilder: (_, index){
          final monument = results[index];
          return ListTile(
            leading: const Icon(Icons.place_outlined,color: Ccolors.primary,),
            title: Text(monument.name),
            onTap: () => controller.selectFromSearch(monument),
          );
        }),
    );
  }
}