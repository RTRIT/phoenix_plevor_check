import 'package:get/get.dart';
import 'package:phoenix_plevor_check/data/repository/equipment_repository_impl.dart';
import 'package:phoenix_plevor_check/domain/equipment_repository.dart';

import 'rfid_scan_controller.dart';

class RfidScanBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<EquipmentRepository>(() => EquipmentRepositoryImpl());
    Get.lazyPut(() => RfidScanController(Get.find()));
  }
  // region the statuses
  RxBool initialized = false.obs;
  RxBool connected = false.obs;
  //endregion region statuses

  //region stauts ios
  RxString iosDeviceStatusMsg = ''.obs;
  RxString iosDeviceName = ''.obs;
  RxBool iosConnected = false.obs;
  //endregion region status ios

  RxString rfidCode = ''.obs;
}
