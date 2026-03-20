import 'package:brady_flutter_plugin/brady_flutter_plugin.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:phoenix_plevor_check/domain/translation_repository.dart';
import 'package:phoenix_plevor_check/model/user_model.dart';

class DataController extends SuperController {
  UserModel? user;
  String? connectedPrinter;

  Future<void> fetchAndSetLanguage() async {
    var translationRepository = Get.find<TranslationRepository>();
    try {
      Get.clearTranslations();
      var translations = await translationRepository.getTranslations();
      Get.addTranslations(translations.keys);
      Get.forceAppUpdate();
      setAppLanguage();
    } catch (_) {
    }
  }

  void setAppLanguage() {
    if (user != null) {
      var locale = Locale(user!.getLanguage().languageCode ?? 'en', user!.getLanguage().countryCode ?? 'US');
      Get.updateLocale(locale);
    }
  }

  void setConnectedPrinter() {
    var bradyPlugin = BradyFlutterPlugin();
    bradyPlugin.getPrinterName().then((value) {
      connectedPrinter = value;
      update();
    });
  }


  @override
  void onDetached() {
    // TODO: implement onDetached
  }

  @override
  void onHidden() {
    // TODO: implement onHidden
  }

  @override
  void onInactive() {
    // TODO: implement onInactive
  }

  @override
  void onPaused() {
    // TODO: implement onPaused
  }

  @override
  void onResumed() {
    // TODO: implement onResumed
  }
}
