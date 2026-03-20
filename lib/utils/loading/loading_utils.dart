import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import 'package:phoenix_plevor_check/utils/exceptions/exception_mapper.dart';

class LoadingUtils {
  static showLoading({String? status}) {
    if (EasyLoading.isShow) {
      EasyLoading.dismiss();
    }
    EasyLoading.show(status: status ?? 'K_8'.tr);
  }

  static hideLoading() {
    EasyLoading.dismiss();
  }

  static showError(Object message, {Duration? duration}) {
    EasyLoading.showError(
      ExceptionMessageMapper.getMessage(message),
      duration: duration,
    );
  }

  static showMessage(String message) {
    EasyLoading.showSuccess(message);
  }
}
