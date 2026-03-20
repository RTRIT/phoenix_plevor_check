import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:phoenix_plevor_check/data/api/network_client.dart';
import 'package:phoenix_plevor_check/data/repository/auth_repository_impl.dart';
import 'package:phoenix_plevor_check/data/repository/search_repository_impl.dart';
import 'package:phoenix_plevor_check/data/repository/translation_repository_impl.dart';
import 'package:phoenix_plevor_check/data_controller.dart';
import 'package:phoenix_plevor_check/domain/equipment_repository.dart';
import 'package:phoenix_plevor_check/data/repository/equipment_repository_impl.dart';
import 'package:phoenix_plevor_check/domain/auth_repository.dart';
import 'package:phoenix_plevor_check/domain/search_repository.dart';
import 'package:phoenix_plevor_check/domain/translation_repository.dart';
import 'package:phoenix_plevor_check/ui/config.dart';
import 'package:phoenix_plevor_check/ui/screen/rfid_scan/rfid_scan_controller2.dart';
import 'package:phoenix_plevor_check/utils/app_interceptor/app_interceptor.dart';
import 'package:phoenix_plevor_check/utils/log/dio_logger.dart';
import 'package:phoenix_plevor_check/utils/shared_pref/prefs_utils.dart';

class MainBinding extends Bindings {
  @override
  Future<void> dependencies() async {
    ///provide super controller
    Get.put(DataController(), permanent: true);

    /// provide Dio
    await Get.putAsync<Dio>(() async {
      final serverName = PrefsUtils().serverName;
      var dio = Dio();
      dio.options = BaseOptions(
        baseUrl: 'https://$serverName.plevoserver.de/api.php',
        connectTimeout: const Duration(seconds: 20),
        receiveTimeout: const Duration(seconds: 20),
        sendTimeout: const Duration(seconds: 20),
      );

      dio.interceptors.add(AppInterceptor(dio: dio));
      if (showApiInterceptor) {
        dio.interceptors.add(dioLoggerInterceptor(tag: 'Plevo-REST:'));
      }
      return dio;
    }, permanent: true);
    Get.put(HTTPProvider(), permanent: true);
    Get.put<AuthRepository>(AuthRepositoryImpl(), permanent: true);
    Get.put<TranslationRepository>(TranslationRepositoryImpl(),
        permanent: true);
    Get.put<EquipmentRepository>(EquipmentRepositoryImpl(), permanent: true);
    Get.put<SearchRepository>(SearchRepositoryImpl(), permanent: true);
    Get.lazyPut<EquipmentRepository>(() => EquipmentRepositoryImpl(),
        fenix: true);
    Get.put(RfidScanController2(Get.find()), permanent: true);
    //endregion dio
  }
}
