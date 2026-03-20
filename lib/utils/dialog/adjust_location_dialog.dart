import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:phoenix_plevor_check/ui/screen/equipment_detail/index/equipment_detail_controller.dart';
import 'package:phoenix_plevor_check/utils/dialog/confirm_dialog.dart';

class AdjustLocationDialog extends GetWidget<EquipmentDetailController> {
  const AdjustLocationDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      clipBehavior: Clip.antiAlias,
      insetPadding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Container(
        constraints: BoxConstraints(minHeight: 200.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 8),
            Padding(
              padding: EdgeInsets.only(left: 8.w, right: 8.w),
              child: Row(
                children: [
                  Text(
                    'K_52'.tr,
                    style: Get.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                  ),
                  const Spacer(),
                  CircleAvatar(
                    backgroundColor: Get.theme.colorScheme.secondaryContainer,
                    child: IconButton(
                      onPressed: () {
                        Get.back();
                      },
                      icon: const Icon(Icons.close),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Obx(() {
              if (controller.binding.hasLocations.value) {
                return InkWell(
                  onTap: () {
                    controller.binding.hasLocations.value = false;
                  },
                  child: Container(
                    width: 32.w,
                    margin: EdgeInsets.only(left: 8.w, right: 8.w),
                    decoration: BoxDecoration(
                      color: Get.theme.colorScheme.secondaryContainer,
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                    child: Icon(Icons.arrow_back_outlined, color: Theme.of(context).primaryColorDark),
                  ),
                );
              }
              return const SizedBox();
            }),
            const SizedBox(height: 12),
            Obx(() {
              return !controller.binding.hasLocations.value
                  ? Flexible(
                child: Container(
                  color: Get.theme.colorScheme.primaryContainer,
                  child: ListView.separated(
                    shrinkWrap: true,
                    padding: EdgeInsets.zero,
                    itemCount: controller.binding.coverLocations.length,
                    itemBuilder: (ctx, index) {
                      var coverLocation = controller.binding.coverLocations[index];
                      return ListTile(
                        title: Text(coverLocation.name ?? ''),
                        onTap: () {
                          controller.binding.coverLocationId = coverLocation.id ?? '';
                          controller.getLocationsById();
                        },
                      );
                    },
                    separatorBuilder: (BuildContext context, int index) {
                      return const Divider();
                    },
                  ),
                ),
              )
                  : Flexible(
                child: Container(
                  color: Get.theme.colorScheme.primaryContainer,
                  child: ListView.separated(
                    shrinkWrap: true,
                    padding: EdgeInsets.zero,
                    itemCount: controller.binding.locations.length,
                    itemBuilder: (ctx, index) {
                      var location = controller.binding.locations[index];
                      return ListTile(
                        title: Padding(
                          padding: EdgeInsets.only(left: location.leftPadding),
                          child: Text(location.title ?? ''),
                        ),
                        onTap: () {
                          controller.binding.locationId = location.id ?? '';
                          Get.dialog(ConfirmDialog(
                            title: 'K_52'.tr,
                            content: 'K_68'.tr,
                            onConfirm: () {
                              controller.selectLocation();
                            },
                          ));
                        },
                      );
                    },
                    separatorBuilder: (BuildContext context, int index) {
                      return const Divider();
                    },
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
