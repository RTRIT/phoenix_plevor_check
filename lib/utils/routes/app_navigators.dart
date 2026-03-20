import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:phoenix_plevor_check/model/equipment/complete/form_model.dart';
import 'package:phoenix_plevor_check/model/equipment/wizard_info_model.dart';
import 'package:phoenix_plevor_check/utils/enum/equipment_status.dart';
import 'package:phoenix_plevor_check/utils/routes/app_routes.dart';

class AppNavigators {
  static Future<dynamic>? gotoHome() {
    return Get.offAllNamed(AppRoutes.home);
  }

  static Future<dynamic>? gotoSplash() {
    return Get.offAllNamed(AppRoutes.splash);
  }

  static Future<dynamic>? gotoLogin() {
    return Get.offAllNamed(AppRoutes.login);
  }

  static Future<dynamic>? gotoEquipmentList({required EquipmentStatus status}) {
    return Get.toNamed(AppRoutes.equipmentList, arguments: status);
  }

  static Future<dynamic>? gotoEquipmentDetail({required String equipmentId, VoidCallback? onBack}) {
    return Get.toNamed(AppRoutes.equipmentDetail, arguments: {
      'equipmentId': equipmentId,
      'onBack': onBack,
    });
  }

  static Future<dynamic>? gotoSearchEquipment() {
    return Get.toNamed(AppRoutes.searchEquipment);
  }

  static Future<dynamic>? gotoEquipmentSigning() {
    return Get.toNamed(AppRoutes.equipmentSigning);
  }

  static Future<dynamic>? gotoProperties() {
    return Get.toNamed(AppRoutes.properties);
  }

  static Future<dynamic>? gotoQrScan() {
    return Get.toNamed(AppRoutes.qrScan);
  }

  static Future<dynamic>? gotoSelectCategory() {
    return Get.toNamed(AppRoutes.selectCategory);
  }

  static Future<dynamic>? gotoSelectBasicInfo({required WizardInfo wizard}) {
    return Get.toNamed(AppRoutes.selectBasicInfo, arguments: wizard);
  }

  static Future<dynamic>? gotoEditingDataEquipment({
    required List<FormModel> forms,
    required String equipmentId,
    bool? isFromDetail,
  }) {
    return Get.toNamed(AppRoutes.editingDataEquipment, arguments: {
      'forms': forms,
      'equipmentId': equipmentId,
      'isFromDetail': isFromDetail,
    });
  }

  static Future<dynamic>? gotoRfidScan() {
    return Get.toNamed(AppRoutes.rfidScan);
  }

  static Future<dynamic>? gotoRfidConfig() {
    return Get.toNamed(AppRoutes.rfidConfig);
  }
}
