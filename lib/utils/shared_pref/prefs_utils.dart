import 'package:get/get.dart';
import 'package:phoenix_plevor_check/ui/screen/rfid_scan/rfid_consts.dart';
import 'package:phoenix_plevor_check/utils/key/keys.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PrefsUtils {
  static final _instance = Get.find<SharedPreferences>();

  //region init
  static Future<dynamic> init() async {
    await Get.putAsync<SharedPreferences>(() => SharedPreferences.getInstance(), permanent: true);
  }

  //endregion init

  //region user token

  //region user token
  String get userToken => _instance.getString(PrefKeys.userToken) ?? '';

  set userToken(String token) {
    _instance.setString(PrefKeys.userToken, token);
  }

  String get refreshToken => _instance.getString(PrefKeys.refreshToken) ?? '';

  set refreshToken(String token) {
    _instance.setString(PrefKeys.refreshToken, token);
  }

  String get userId => _instance.getString(PrefKeys.userId) ?? '';

  set userId(String token) {
    _instance.setString(PrefKeys.userId, token);
  }

  //endregion user token

  //region server name
  String get serverName => _instance.getString(PrefKeys.serverName) ?? '';

  set serverName(String serverName) {
    _instance.setString(PrefKeys.serverName, serverName);
  }
  //endregion server name

  //region app language
  String get appLanguage => _instance.getString(PrefKeys.appLanguage) ?? 'en';

  set appLanguage(String appLanguage) {
    _instance.setString(PrefKeys.appLanguage, appLanguage);
  }

  void clear() {
    _instance.clear();
  }
  //endregion app language

  //region android device communication type
  String get androidDeviceCommunicationType =>
      _instance.getString(PrefKeys.androidDeviceCommunicationType) ?? RfidConsts.communicationTypeBLE;

  set androidDeviceCommunicationType(String androidDeviceCommunicationType) {
    _instance.setString(PrefKeys.androidDeviceCommunicationType, androidDeviceCommunicationType);
  }
  //endregion android device communication type

  //region android frequency type
  String get androidFrequencyType => _instance.getString(PrefKeys.androidDeviceFrequency) ?? RfidConsts.frequencyUHF;

  set androidFrequencyType(String androidFrequencyType) {
    _instance.setString(PrefKeys.androidDeviceFrequency, androidFrequencyType);
  }
  //endregion android frequency type
}

PrefsUtils appPrefs = PrefsUtils();
