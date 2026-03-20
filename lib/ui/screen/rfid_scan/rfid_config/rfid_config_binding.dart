import 'package:get/get.dart';
import 'package:phoenix_plevor_check/ui/screen/rfid_scan/rfid_consts.dart';

import 'rfid_config_controller.dart';

class RFIDConfigBinding extends Bindings {
  final List<String> frequencies = [RfidConsts.frequencyHF,RfidConsts.frequencyUHF];
  final List<String> communicationTypes = [RfidConsts.communicationTypeBluetooth,RfidConsts.communicationTypeBLE,RfidConsts.communicationTypeUSB];

  @override
  void dependencies() {
    Get.lazyPut(() => RFIDConfigController());
  }
}
