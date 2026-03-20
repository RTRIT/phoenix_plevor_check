// ignore_for_file: deprecated_member_use

import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:phoenix_plevor_check/data/api/network_client.dart';

class ExceptionMessageMapper {
  static String getMessage(Object object) {
    switch (object.runtimeType) {
      case CustomException:
        return _getCustomMessage(object as CustomException);
      case DioError:
        return _getDioMessage(object as DioError);
      case Exception:
        return '${object.runtimeType} exception';
      case String:
        return object.toString();
      default:
        return 'Unknown exception';
    }
  }

  static String _getCustomMessage(CustomException e) {
    if (e.message == 'AUTH01') {
      return 'Please enter correct username and password';
    }
    if (e.message == 'EQ_CODE_VALIDATION_FAILED') {
      return 'K_135'.tr;
    }
    return '${e.errorMessage}';
  }

  static String _getDioMessage(DioError e) {
    try {
      var data = e.response?.data;
      if (data != null && data['message'] != null) {
        return data['message'];
      } else {
        return e.message.toString();
      }
    } catch (e) {
      return e.toString();
    }
  }
}
