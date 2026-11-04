import 'package:aplikasi_magang/util/constants/sizes.dart';
import 'package:flutter/material.dart';

class CeventList extends StatelessWidget {
  const CeventList({
    super.key,
    required this.itemCount,
    this.mainAxisExtent,
    required this.itemBuilder,
  });

  final int itemCount;
  final double? mainAxisExtent;
  final Widget? Function(BuildContext, int) itemBuilder;
  

  @override
  Widget build(BuildContext context) {
    return Column(
      children: 
        List.generate(itemCount, (index){
          final item = itemBuilder(context, index);
          if (item == null) return const SizedBox.shrink();
            final isLast = index == itemCount -1 ;
            return Padding(padding: 
            EdgeInsets.only(bottom: isLast ? 0 : Csizes.gridViewSpacing),
            child: item,);
          
        })
      
    );
  }
}
