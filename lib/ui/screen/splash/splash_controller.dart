import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:phoenix_plevor_check/data_controller.dart';
import 'package:phoenix_plevor_check/domain/auth_repository.dart';
import 'package:phoenix_plevor_check/domain/translation_repository.dart';
import 'package:phoenix_plevor_check/model/user_model.dart';
import 'package:phoenix_plevor_check/utils/log/my_logger.dart';
import 'package:phoenix_plevor_check/utils/routes/app_navigators.dart';
import 'package:phoenix_plevor_check/utils/shared_pref/prefs_utils.dart';

import 'splash_binding.dart';

class SplashController extends GetxController {
  final SplashBinding binding = SplashBinding();

  SplashController(this._authRepository, this._translationRepository);

  final AuthRepository _authRepository;
  final TranslationRepository _translationRepository;

  final DataController dataController = Get.find<DataController>();

  UserModel? user;

  @override
  void onInit() async {
    super.onInit();
    await fetchLanguage();
    await _checkLogin();
  }

  // check login
  _checkLogin() async {
    if (PrefsUtils().userToken != '') {
      try {
        user = await _authRepository.validateToken();
        dataController.user = user;
        await _setAppLanguage();
        AppNavigators.gotoHome();
      } catch (e) {
        MyLogger.d(e);
        AppNavigators.gotoLogin();
      }
    } else {
      AppNavigators.gotoLogin();
    }
  }

  Future<void> fetchLanguage() async {
    try {
      Get.clearTranslations();
      var translations = await _translationRepository.getTranslations();
      Get.addTranslations(translations.keys);
    } catch (e) {
      MyLogger.d('fetchLanguage error: $e');
    }
  }

  Future<void> _setAppLanguage() async {
    if (user != null) {
      var locale = Locale(user!.getLanguage().languageCode ?? 'en',
          user!.getLanguage().countryCode ?? 'US');
      await Get.updateLocale(locale);
    }
  }
}
