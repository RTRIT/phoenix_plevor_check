import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:phoenix_plevor_check/ui/component/component_button.dart';
import 'package:phoenix_plevor_check/ui/item/equipment_list_item.dart';
import 'package:phoenix_plevor_check/ui/screen/equipment_detail/index/equipment_detail_binding.dart';
import 'package:phoenix_plevor_check/ui/screen/equipment_detail/index/equipment_detail_controller.dart';
import 'package:phoenix_plevor_check/ui/screen/equipment_detail/index/equipment_detail_screen.dart';

import '../../ui/component/component_divider.dart';

class OperatorEquipmentsDialog extends GetWidget<EquipmentDetailController> {
  const OperatorEquipmentsDialog({super.key});

  void navigate({required String equipmentId}){
    Get.to(
          () => EquipmentDetailScreen(
        tag: equipmentId,
      ),
      binding: EquipmentDetailBinding(
        tag: equipmentId,
      ),
      arguments: equipmentId,
      preventDuplicates: false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      insetPadding: EdgeInsets.symmetric(horizontal: 20.w),
      clipBehavior: Clip.antiAlias,
      child: Padding(
        padding: EdgeInsets.all(8.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'K_56'.tr,
              style: Get.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
            Gap(8.h),
            Flexible(
              child: Obx(() {
                return Scrollbar(
                  child: ListView.separated(
                    shrinkWrap: true,
                    itemBuilder: (c, i) {
                      var item = controller.binding.operatorEquipments[i];
                      return EquipmentListItem(
                        item: item,
                        status: item.equipmentStatus,
                        onTap: () {
                          navigate(equipmentId: item.id ?? '');
                        },
                      );
                    },
                    separatorBuilder: (i, c) {
                      return const ComponentDivider(
                        thickness: 0.3,
                      );
                    },
                    itemCount: controller.binding.operatorEquipments.length,
                  ),
                );
              }),
            ),
            Gap(8.h),
            ComponentButton(
              text: 'K_38'.tr,
              onTap: () {
                Get.back();
              },
            ),
          ],
        ),
      ),
    );
  }
}
