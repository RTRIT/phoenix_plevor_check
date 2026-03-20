import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:phoenix_plevor_check/data_controller.dart';
import 'package:phoenix_plevor_check/domain/auth_repository.dart';
import 'package:phoenix_plevor_check/domain/translation_repository.dart';
import 'package:phoenix_plevor_check/model/user_model.dart';
import 'package:phoenix_plevor_check/ui/config.dart';
import 'package:phoenix_plevor_check/utils/keyboard/keyboard_utils.dart';
import 'package:phoenix_plevor_check/utils/loading/loading_utils.dart';
import 'package:phoenix_plevor_check/utils/log/my_logger.dart';
import 'package:phoenix_plevor_check/utils/routes/app_navigators.dart';
import 'package:phoenix_plevor_check/utils/shared_pref/prefs_utils.dart';

import 'login_binding.dart';

class LoginController extends GetxController {
  LoginController(this._authRepository, this._translationRepository);

  final AuthRepository _authRepository;
  final TranslationRepository _translationRepository;
  final LoginBinding binding = LoginBinding();

  final formKey = GlobalKey<FormState>();

  //region controllers
  final TextEditingController serverNameController =
      TextEditingController(text: defaultCredentials['serverName']);
  final TextEditingController userNameController =
      TextEditingController(text: defaultCredentials['userName']);
  final TextEditingController passwordController =
      TextEditingController(text: defaultCredentials['password']);

  UserModel? user;

  //endregion controllers

  Future<void> login() async {
    if (formKey.currentState?.validate() == true) {
      KeyboardUtils.hideKeyboard();
      LoadingUtils.showLoading(status: 'Loading...');
      try {
        user = await _authRepository.login(
          serverName: serverNameController.text,
          userName: userNameController.text,
          password: passwordController.text,
        );
        var dataController = Get.find<DataController>();
        dataController.user = user;
        if (user?.token != null || user?.token != '') {
          PrefsUtils().userToken = user?.token ?? '';
          PrefsUtils().refreshToken = user?.refreshToken ?? '';
          PrefsUtils().userId = user?.id ?? '';
        }
        TextInput.finishAutofillContext();
        await fetchLanguage();
        _setAppLanguage();
        LoadingUtils.hideLoading();
        AppNavigators.gotoHome();
      } catch (e) {
        LoadingUtils.hideLoading();
        LoadingUtils.showError(e);
      }
    }
  }

  Future<void> fetchLanguage() async {
    try {
      Get.clearTranslations();
      var translations = await _translationRepository.getTranslations();
      Get.addTranslations(translations.keys);
      Get.forceAppUpdate();
    } catch (e) {
      MyLogger.d('fetchLanguage error: $e');
    }
  }

  void _setAppLanguage() {
    if (user != null) {
      var locale = Locale(user!.getLanguage().languageCode ?? 'en', user!.getLanguage().countryCode ?? 'US');
      Get.updateLocale(locale);
    }
  }

  onAddDefaultCredentials() {
    if (autoFillCredentials) {
      serverNameController.text = defaultCredentials['serverName'] ?? '';
      userNameController.text = defaultCredentials['userName'] ?? '';
      passwordController.text = defaultCredentials['password'] ?? '';
    }
  }
}
