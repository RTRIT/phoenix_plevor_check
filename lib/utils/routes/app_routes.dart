import 'package:get/get.dart';
import 'package:phoenix_plevor_check/ui/screen/add_new_equipment/editing_data_equipment/editing_data_equipment_binding.dart';
import 'package:phoenix_plevor_check/ui/screen/add_new_equipment/editing_data_equipment/editing_data_equipment_screen.dart';
import 'package:phoenix_plevor_check/ui/screen/add_new_equipment/select_basic_info/select_basic_info_binding.dart';
import 'package:phoenix_plevor_check/ui/screen/add_new_equipment/select_basic_info/select_basic_info_screen.dart';
import 'package:phoenix_plevor_check/ui/screen/add_new_equipment/select_category/select_category_binding.dart';
import 'package:phoenix_plevor_check/ui/screen/add_new_equipment/select_category/select_category_screen.dart';
import 'package:phoenix_plevor_check/ui/screen/equipment_detail/index/equipment_detail_binding.dart';
import 'package:phoenix_plevor_check/ui/screen/equipment_detail/index/equipment_detail_screen.dart';
import 'package:phoenix_plevor_check/ui/screen/equipment_detail/info/equipment_action/equipment_signing_screen.dart';
import 'package:phoenix_plevor_check/ui/screen/equipment_list/equipment_list_binding.dart';
import 'package:phoenix_plevor_check/ui/screen/equipment_list/equipment_list_screen.dart';
import 'package:phoenix_plevor_check/ui/screen/home/home_binding.dart';
import 'package:phoenix_plevor_check/ui/screen/home/home_screen.dart';
import 'package:phoenix_plevor_check/ui/screen/login/login_binding.dart';
import 'package:phoenix_plevor_check/ui/screen/login/login_screen.dart';
import 'package:phoenix_plevor_check/ui/screen/properties/properties_binding.dart';
import 'package:phoenix_plevor_check/ui/screen/properties/properties_screen.dart';
import 'package:phoenix_plevor_check/ui/screen/qr_scan/qr_scan_binding.dart';
import 'package:phoenix_plevor_check/ui/screen/qr_scan/qr_scan_screen.dart';
import 'package:phoenix_plevor_check/ui/screen/rfid_scan/rfid_config/rfid_config_binding.dart';
import 'package:phoenix_plevor_check/ui/screen/rfid_scan/rfid_config/rfid_config_screen.dart';
import 'package:phoenix_plevor_check/ui/screen/rfid_scan/rfid_scan_binding.dart';
import 'package:phoenix_plevor_check/ui/screen/rfid_scan/rfid_scan_screen.dart';
import 'package:phoenix_plevor_check/ui/screen/search_equipment/search_equipment_binding.dart';
import 'package:phoenix_plevor_check/ui/screen/search_equipment/search_equipment_screen.dart';
import 'package:phoenix_plevor_check/ui/screen/splash/splash_binding.dart';
import 'package:phoenix_plevor_check/ui/screen/splash/splash_screen.dart';

class AppRoutes {
  static const String splash = '/splash';
  static const String login = '/login';
  static const String home = '/home';
  static const String equipmentList = '/equipment_list';
  static const String equipmentDetail = '/equipment_detail';
  static const String searchEquipment = '/search_equipment';
  static const String equipmentSigning = '/equipment_signing';
  static const String properties = '/properties';
  static const String qrScan = '/qrScan';
  static const String selectCategory = '/select_category';
  static const String selectBasicInfo = '/select_basic_info';
  static const String editingDataEquipment = '/editing_data_equipment';
  static const String rfidScan = '/rfid_scan';
  static const String rfidConfig = '/rfid_config';
}

var routes = [
  GetPage(
    name: AppRoutes.login,
    page: () => const LoginScreen(),
    bindings: [
      LoginBinding(),
    ],
  ),
  GetPage(
    name: AppRoutes.splash,
    page: () => const SplashScreen(),
    bindings: [
      SplashBinding(),
    ],
  ),
  GetPage(
    name: AppRoutes.home,
    page: () => const HomeScreen(),
    bindings: [
      HomeBinding(),
    ],
  ),
  GetPage(
    name: AppRoutes.equipmentList,
    page: () => const EquipmentListScreen(),
    bindings: [
      EquipmentListBinding(),
    ],
  ),
  GetPage(
    name: AppRoutes.equipmentDetail,
    page: () => const EquipmentDetailScreen(),
    bindings: [
      EquipmentDetailBinding(),
    ],
  ),
  GetPage(
    name: AppRoutes.searchEquipment,
    page: () => const SearchEquipmentScreen(),
    bindings: [
      SearchEquipmentBinding(),
    ],
  ),
  GetPage(
    name: AppRoutes.equipmentSigning,
    page: () => const EquipmentSigningScreen(),
    bindings: [
      EquipmentDetailBinding(),
    ],
  ),
  GetPage(
    name: AppRoutes.properties,
    page: () =>  PropertiesScreen(),
    bindings: [
      PropertiesBinding(),
    ],
  ),
  GetPage(
    name: AppRoutes.qrScan,
    page: () => const QrScanScreen(),
    bindings: [
      QrScanBinding(),
    ],
  ),
  GetPage(
    name: AppRoutes.selectCategory,
    page: () => const SelectCategoryScreen(),
    bindings: [
      SelectCategoryBinding(),
    ],
  ),
  GetPage(
    name: AppRoutes.selectBasicInfo,
    page: () => const SelectBasicInfoScreen(),
    bindings: [
      SelectBasicInfoBinding(),
    ],
  ),
  GetPage(
    name: AppRoutes.editingDataEquipment,
    page: () => const EditingDataEquipmentScreen(),
    bindings: [
      EditingDataEquipmentBinding(),
    ],
  ),
  GetPage(
    name: AppRoutes.rfidScan,
    page: () => const RfidScanScreen(),
    bindings: [
      RfidScanBinding(),
    ],
  ),
  GetPage(
    name: AppRoutes.rfidConfig,
    page: () => const RFIDConfigScreen(),
    bindings: [
      RFIDConfigBinding(),
    ],
  ),
];
