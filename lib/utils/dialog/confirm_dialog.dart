import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class ConfirmDialog extends StatelessWidget {
  const ConfirmDialog({super.key, this.onConfirm, this.onCancel, required this.title, required this.content});

  final VoidCallback? onConfirm;
  final VoidCallback? onCancel;
  final String? title;
  final String content;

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
            if (title != null)
              Text(
                title!,
                style: Get.textTheme.headlineMedium?.copyWith(
                  color: Get.theme.primaryColor,
                ),
              ),
            Gap(8.h),
            Text(
              content,
              style: Get.textTheme.bodyLarge,
            ),
            Gap(16.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: () {
                    Get.back();
                    onCancel?.call();
                  },
                  child: Text('K_64'.tr.toUpperCase(),
                      style: Get.textTheme.bodyLarge?.copyWith(
                        color: Get.theme.primaryColor,
                      )),
                ),
                Gap(16.w),
                TextButton(
                  onPressed: () {
                    onConfirm?.call();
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
