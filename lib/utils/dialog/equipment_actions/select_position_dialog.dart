import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:phoenix_plevor_check/model/equipment/repair_position_model.dart';
import 'package:phoenix_plevor_check/utils/extension/string_extension.dart';

class SelectPositionDialog extends StatelessWidget {
  final List<RepairPositionModel> positions;
  final Function(String) onSelected;

  const SelectPositionDialog({
    super.key,
    required this.positions,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      clipBehavior: Clip.antiAlias,
      insetPadding: EdgeInsets.all(16.w),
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
                  'K_96'.tr,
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
            Gap(12.h),
            Expanded(
              child: ListView.separated(
                shrinkWrap: true,
                itemCount: positions.length,
                itemBuilder: (ctx, index) {
                  var position = positions[index];
                  return ListTile(
                    onTap: () {
                      Get.back();
                      onSelected(position.id.avoidNull());
                    },
                    title: Text(position.title ?? '', style: Get.textTheme.bodyLarge),
                  );
                },
                separatorBuilder: (ctx, index) {
                  return const Divider();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
