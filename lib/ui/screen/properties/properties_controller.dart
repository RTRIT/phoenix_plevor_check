import 'package:get/get.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:phoenix_plevor_check/data_controller.dart';
import 'package:phoenix_plevor_check/domain/translation_repository.dart';
import 'package:phoenix_plevor_check/model/user_model.dart';
import 'package:phoenix_plevor_check/ui/screen/rfid_scan/rfid_scan_controller2.dart';
import 'package:phoenix_plevor_check/utils/launcher/launch_utils.dart';
import 'package:phoenix_plevor_check/utils/loading/loading_utils.dart';
import 'package:phoenix_plevor_check/utils/shared_pref/prefs_utils.dart';

import 'properties_binding.dart';

class PropertiesController extends GetxController {
  final DataController dataController = Get.find<DataController>();
  final RfidScanController2 rfidController = Get.find<RfidScanController2>();

  final TranslationRepository _translationRepository;

  PropertiesController(this._translationRepository);

  final PropertiesBinding binding = PropertiesBinding();

  RxString selectedProperty = 'en'.obs;

  RxList<AvailableLanguage> languages = <AvailableLanguage>[].obs;

  Rx<UserModel> user = UserModel().obs;

  RxString appVersion = ''.obs;
  RxString serverPath = ''.obs;

  @override
  void onInit() {
    super.onInit();
    _loadUserSelectedLanguage();
    initData();
  }

  void initData() {
    user.value = Get.find<DataController>().user ?? UserModel();
    languages.value =
        dataController.user?.availableLanguages ?? <AvailableLanguage>[];
    var serverName = appPrefs.serverName;
    serverPath.value = 'https://$serverName.plevoserver.de';
    _getPackageInfo();
  }

  _getPackageInfo() {
    PackageInfo.fromPlatform().then((packageInfo) {
      if (packageInfo.version.isNotEmpty &&
          packageInfo.buildNumber.isNotEmpty) {
        appVersion.value =
            'Plevo Check - Version ${packageInfo.version}.${packageInfo.buildNumber}';
      }
    });
  }

  Future<void> _loadUserSelectedLanguage() async {
    selectedProperty.value =
        dataController.user?.getLanguage().languageCode ?? 'en';
  }

  Future<void> updateLanguage(AvailableLanguage availableLanguage) async {
    LoadingUtils.showLoading();
    try {
      await _translationRepository.updateUserLanguage(availableLanguage);
      dataController.user?.language = availableLanguage.language ?? 'English';
      selectedProperty.value = availableLanguage.languageCode ?? 'en';
      Get.updateLocale(availableLanguage.getLocale());
      LoadingUtils.hideLoading();
    } catch (e) {
      LoadingUtils.hideLoading();
      LoadingUtils.showError(e);
    }
  }

  void openDocument() {
    var url = user.value.documentation;
    if (url != null && url.isNotEmpty) {
      LauncherUtils.launchURL(url);
    }
  }

  @override
  void dispose() {
    super.dispose();
  }
}
