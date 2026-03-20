import 'package:get/get.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:phoenix_plevor_check/data/repository/equipment_repository_impl.dart';
import 'package:phoenix_plevor_check/domain/equipment_repository.dart';

import 'qr_scan_controller.dart';

class QrScanBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<EquipmentRepository>(() => EquipmentRepositoryImpl());
    Get.lazyPut(() => QrScanController(Get.find()));
  }

  final MobileScannerController qrController = MobileScannerController();
}
