import 'package:aplikasi_magang/common/widgets/containers/primary_header_container.dart';
import 'package:flutter/material.dart';

class BackgroundPath extends StatelessWidget {
  const BackgroundPath({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            CprimaryHeaderContainer(
              child: Column(
                children: [
                  
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
