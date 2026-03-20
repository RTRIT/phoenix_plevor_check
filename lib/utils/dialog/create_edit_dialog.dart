import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:phoenix_plevor_check/ui/component/component_button.dart';
import 'package:phoenix_plevor_check/utils/extension/string_extension.dart';

class CreateEditDialog extends StatelessWidget {
  const CreateEditDialog({super.key, this.onCreateNew, this.onEdit});

  final VoidCallback? onCreateNew;
  final VoidCallback? onEdit;

  @override
  Widget build(BuildContext context) {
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
            Text(
              'K_159'.hardCode(),
              style: Get.textTheme.headlineMedium?.copyWith(
                color: Get.theme.primaryColor,
              ),
            ),
            Gap(20.h),
            Row(
              children: [
                Expanded(child: ComponentButton(text: 'K_160'.hardCode(), onTap: onCreateNew,isFullWidth: true,)),
                Gap(16.w),
                Expanded(child: ComponentButton(text: 'Edit', onTap: onEdit,isFullWidth: true,)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
