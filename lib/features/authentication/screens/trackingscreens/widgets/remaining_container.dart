import 'package:aplikasi_magang/features/authentication/screens/trackingscreens/widgets/info_column.dart';
import 'package:aplikasi_magang/util/constants/colors.dart';
import 'package:flutter/material.dart';

class RemainingInfoCard extends StatelessWidget {
  const RemainingInfoCard({
    super.key,
    required this.distanceText,
    required this.durationText,
  });

  final String distanceText;
  final String durationText;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Ccolors.primary, width: 1.5),
      ),
      child: Column(
        children: [
          const Text(
            'Remaining',
            style: TextStyle(
              fontSize: 12,
              color: Ccolors.grey,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Expanded(
                child: InfoColumn(
                  icon: Icons.route_rounded,
                  label: 'jarak',
                  value: distanceText.isEmpty ? '-' : distanceText,
                ),
               
              ),
              const SizedBox(height: 40, child: VerticalDivider(color: Ccolors.grey, thickness: 1,)
              ,),
              Expanded(
                child: InfoColumn(icon: Icons.av_timer, label: 'Waktu', value: durationText.isEmpty ? '-' : durationText))
            ],
          ),
        ],
      ),
    );
  }
}
