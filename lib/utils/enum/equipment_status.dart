import 'package:flutter/material.dart';
import 'package:get/get.dart';

enum EquipmentStatus { overdue, ok, warning, none, inactive }

extension EquipmentStatusExt on EquipmentStatus {
  Color get color {
    switch (this) {
      case EquipmentStatus.overdue:
        return Colors.deepOrangeAccent;
      case EquipmentStatus.ok:
        return Colors.greenAccent;
      case EquipmentStatus.warning:
        return Colors.orangeAccent;
      case EquipmentStatus.none:
        return Colors.transparent;
      case EquipmentStatus.inactive:
        return Colors.grey;
    }
  }

  String get getName {
    switch (this) {
      case EquipmentStatus.overdue:
        return 'K_9'.tr;
      case EquipmentStatus.ok:
        return 'K_11'.tr;
      case EquipmentStatus.warning:
        return 'K_10'.tr;
      case EquipmentStatus.none:
        return '';
      case EquipmentStatus.inactive:
        return '';
    }
  }
}

EquipmentStatus equipmentStatusFromName(String name) {
  switch (name) {
    case 'overdue':
      return EquipmentStatus.overdue;
    case 'ok':
      return EquipmentStatus.ok;
    case 'warning':
      return EquipmentStatus.warning;
    case 'none':
      return EquipmentStatus.none;
    case 'inactive':
      return EquipmentStatus.inactive;
    default:
      return EquipmentStatus.none;
  }
}
