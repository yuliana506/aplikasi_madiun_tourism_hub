import 'package:aplikasi_magang/features/authentication/screens/trackingscreens/widgets/maneuver_icon.dart';
import 'package:aplikasi_magang/util/constants/colors.dart';
import 'package:flutter/material.dart';

class InstructionBanner extends StatelessWidget {
  const InstructionBanner({
    super.key,
    required this.instruction,
    required this.maneuver,
  });

  final String instruction;
  final String maneuver;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
       color:  Ccolors.primary,
       borderRadius: BorderRadius.circular(16),
       boxShadow: const [BoxShadow(color: Ccolors.darkerGrey, blurRadius: 8, offset: Offset(0, 2))],
      ),
      child: Row(
        children: [
          Icon(maneuverToIcon(maneuver), color: Ccolors.white, size: 28,),
          const SizedBox(width: 12,),
          Expanded(child: 
          Text(instruction, style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
            fontSize: 14
          ),)
          )
        ],
      ),
    );
  }
}
