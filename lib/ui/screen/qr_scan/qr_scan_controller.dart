import 'package:get/get.dart';
import 'package:phoenix_plevor_check/domain/equipment_repository.dart';
import 'package:phoenix_plevor_check/utils/loading/loading_utils.dart';
import 'package:phoenix_plevor_check/utils/routes/app_navigators.dart';

import 'qr_scan_binding.dart';

class QrScanController extends GetxController {
  final QrScanBinding binding = QrScanBinding();

  final EquipmentRepository _equipmentRepository;

  QrScanController(this._equipmentRepository);

  Future<void> scanQrCode({required String qrCode}) async {
    //stop
    binding.qrController.stop();
    LoadingUtils.showLoading();
    try {
      final result = await _equipmentRepository.getByQRCode(qrCode: qrCode);
      if (result.id != null || result.id != '') {
        AppNavigators.gotoEquipmentDetail(equipmentId: result.id!)?.then((value) {
          binding.qrController.start();
        });
      }
      LoadingUtils.hideLoading();
    } catch (e) {
      binding.qrController.start();
      LoadingUtils.hideLoading();
      LoadingUtils.showError(e, duration: const Duration(seconds: 6));
    }
  }
}
