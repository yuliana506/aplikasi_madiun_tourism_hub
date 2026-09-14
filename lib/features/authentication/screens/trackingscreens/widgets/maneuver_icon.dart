
import 'package:flutter/material.dart';

IconData maneuverToIcon(String maneuver){
    switch (maneuver) {
    case 'TURN_LEFT':
    case 'TURN_SHARP_LEFT':
      return Icons.turn_left;
    case 'TURN_SLIGHT_LEFT':
      return Icons.turn_slight_left;
    case 'TURN_RIGHT':
    case 'TURN_SHARP_RIGHT':
      return Icons.turn_right;
    case 'TURN_SLIGHT_RIGHT':
      return Icons.turn_slight_right;
    case 'UTURN_LEFT':
    case 'UTURN_RIGHT':
      return Icons.u_turn_left;
    case 'ROUNDABOUT_LEFT':
    case 'ROUNDABOUT_RIGHT':
      return Icons.roundabout_left;
    case 'ARRIVE':
    case 'ARRIVE_LEFT':
    case 'ARRIVE_RIGHT':
      return Icons.flag;
    case 'DEPART':
    case 'STRAIGHT':
    default:
      return Icons.straight;
  }
}