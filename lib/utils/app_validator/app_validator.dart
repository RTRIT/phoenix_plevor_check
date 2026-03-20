import 'package:get/get.dart';

class AppValidator {
  static String? validateRequired(String? value) {
    if (value == null || value.isEmpty) {
      return 'K_109'.tr;
    }
    return null;
  }
}