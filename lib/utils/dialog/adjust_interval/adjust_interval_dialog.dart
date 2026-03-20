import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart' hide Interval;
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:phoenix_plevor_check/model/equipment/interval_list_model.dart';
import 'package:phoenix_plevor_check/model/equipment/interval_model.dart';
import 'package:phoenix_plevor_check/model/equipment/job_model.dart';
import 'package:phoenix_plevor_check/ui/screen/equipment_detail/index/equipment_detail_controller.dart';

class AdjustIntervalDialog extends GetWidget<EquipmentDetailController> {
  final JobModel job;
  final String jobId;
  final String title;

  const AdjustIntervalDialog({
    super.key,
    required this.title,
    required this.jobId,
    required this.job,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      clipBehavior: Clip.antiAlias,
      insetPadding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Container(
        padding: EdgeInsets.all(8.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 8),
            Row(
              children: [
                Text(
                  title,
                  style: Get.textTheme.titleLarge
                      ?.copyWith(fontWeight: FontWeight.bold),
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
            const SizedBox(height: 12),
            Obx(() {
              return Row(
                children: [
                  DropdownButton2<IntervalModel>(
                    items: (controller
                            .binding.model.value?.intervalList?.intervalNumber
                            ?.toDropdownMenuItemList() ??
                        []),
                    onChanged: (value) {
                      controller.binding.selectedIntervalNumber.value = value;
                    },
                    value: controller.binding.selectedIntervalNumber.value,
                  ),
                  DropdownButton2<IntervalModel>(
                    items: (controller
                            .binding.model.value?.intervalList?.intervalTime
                            ?.toDropdownMenuItemList() ??
                        []),
                    onChanged: (value) {
                      controller.binding.selectedIntervalTime.value = value;
                    },
                    value: controller.binding.selectedIntervalTime.value,
                  ),
                ],
              );
            }),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: () {
                    Get.back();
                    controller.mapData();
                  },
                  child: Text('K_64'.tr.toUpperCase(),
                      style: Get.textTheme.bodyLarge?.copyWith(
                        color: Get.theme.primaryColor,
                      )),
                ),
                Gap(16.w),
                TextButton(
                  onPressed: () {
                    Get.back();
                    controller.adjustInterval(jobId: jobId);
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
  }
}
