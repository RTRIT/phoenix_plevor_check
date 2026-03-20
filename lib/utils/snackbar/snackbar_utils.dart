import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SnackBarUtils {
  static void showSnackBar({required String title,required String message}) {
    Get.snackbar(title, message, backgroundColor: Colors.white.withOpacity(0.8));
  }
}
