import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:phoenix_plevor_check/domain/equipment_repository.dart';
import 'package:phoenix_plevor_check/ui/screen/rfid_scan/rfid_scan_controller2.dart';
import 'package:phoenix_plevor_check/utils/extension/string_extension.dart';
import 'package:phoenix_plevor_check/utils/loading/loading_utils.dart';

class AssignRFIDDialog extends StatelessWidget {
  const AssignRFIDDialog({super.key, required this.title, required this.equipmentId});

  final String equipmentId;
  final String? title;

  @override
  Widget build(BuildContext context) {
    return GetBuilder<AssignRFIDController>(
      init: AssignRFIDController(equipmentId),
      assignId: true,
      builder: (controller) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8.r),
          ),
          insetPadding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Padding(
            padding: EdgeInsets.all(12.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                if (title != null)
                  Text(
                    title!,
                    style: Get.textTheme.headlineMedium?.copyWith(
                      color: Get.theme.primaryColor,
                    ),
                  ),
                Gap(8.h),
                Obx(() {
                  if (controller.rfidScanController2.rfidCode.value.isEmpty) {
                    return Text(
                      'RFID TAG: -',
                      style: Get.textTheme.bodyLarge,
                    );
                  }
                  return Text(
                    'RFID TAG: ${controller.rfidScanController2.rfidCode.value}',
                    style: Get.textTheme.bodyLarge,
                  );
                }),
                Gap(16.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(
                      onPressed: () {
                        Get.back();
                      },
                      child: Text('K_64'.tr.toUpperCase(),
                          style: Get.textTheme.bodyLarge?.copyWith(
                            color: Get.theme.primaryColor,
                          )),
                    ),
                    Gap(16.w),
                    TextButton(
                      onPressed: () {
                        controller.assignRFID();
                      },
                      child: Text(
                        'K_65'.tr.toUpperCase(),
                        style: Get.textTheme.bodyLarge?.copyWith(
                          color: Get.theme.primaryColor,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class AssignRFIDController extends GetxController {
  final EquipmentRepository _equipmentRepository = Get.find<EquipmentRepository>();
  final RfidScanController2 rfidScanController2 = Get.find<RfidScanController2>();

  final String equipmentId;

  AssignRFIDController(this.equipmentId);

  @override
  onInit() {
    super.onInit();
    rfidScanController2.rfidCode.value = '';
  }


  Future<void> assignRFID() async {
    final rfid = rfidScanController2.rfidCode.value;
    if (rfid.isEmpty) {
      LoadingUtils.showMessage('K_163'.hardCode());
      return;
    }
    LoadingUtils.showLoading();
    try {
      await _equipmentRepository.reassignRFIDChip(
        equipmentId: equipmentId,
        rfid: rfid,
      );
      LoadingUtils.hideLoading();
      Get.back();
      LoadingUtils.showMessage('K_162'.hardCode());
    } catch (e) {
      LoadingUtils.hideLoading();
      LoadingUtils.showError(e);
    }
  }
}
