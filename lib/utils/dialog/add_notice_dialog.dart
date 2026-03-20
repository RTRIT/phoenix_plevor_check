import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:phoenix_plevor_check/ui/component/component_button.dart';
import 'package:phoenix_plevor_check/ui/component/component_input.dart';
import 'package:phoenix_plevor_check/ui/screen/equipment_detail/index/equipment_detail_controller.dart';
import 'package:phoenix_plevor_check/utils/file_picker/file_utils.dart';

class AddNoticeDialog extends GetWidget<EquipmentDetailController> {
  const AddNoticeDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      clipBehavior: Clip.antiAlias,
      insetPadding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Container(
        padding: EdgeInsets.all(8.w),
        constraints: BoxConstraints(minHeight: 200.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 8),
            Row(
              children: [
                Text(
                  'K_54'.tr,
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
            const SizedBox(height: 12),
            ComponentInput(
              label: 'K_70'.tr,
              maxLines: 5,
              controller: controller.binding.noticeController,
            ),
            const SizedBox(height: 12),
            Text(
              'K_80'.tr,
              style: Get.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                ComponentButton(
                  text: 'K_71'.tr,
                  backgroundColor: Get.theme.secondaryHeaderColor,
                  onTap: () async {
                    controller.binding.result = await FilePickerUtils.pickSingleFile();
                    controller.binding.filePath = controller.binding.result?.files.single.path;
                    controller.binding.fileName.value = controller.binding.result?.files.single.name;
                  },
                ),
                const SizedBox(width: 12),
                Obx(() {
                  if (controller.binding.fileName.value != null) {
                    return Expanded(
                      child: Text(
                        controller.binding.fileName.value ?? '',
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: Get.textTheme.bodySmall?.copyWith(color: Theme.of(context).primaryColorDark),
                      ),
                    );
                  }
                  return const SizedBox();
                }),
              ],
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 40.h,
              child: ComponentButton(
                text: 'K_72'.tr,
                onTap: () {
                  controller.saveNotice();
                },
                isFullWidth: true,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
