import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:phoenix_plevor_check/utils/keyboard/keyboard_utils.dart';

class DialogWidget extends StatelessWidget {
  final List<Widget> children;
  final String title;
  final VoidCallback? onBack;
  final bool isScrollable;

  const DialogWidget({
    super.key,
    required this.title,
    required this.children,
    this.onBack,
    this.isScrollable = false,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      clipBehavior: Clip.antiAlias,
      insetPadding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Container(
        padding: EdgeInsets.all(8.w),
        constraints: BoxConstraints(minHeight: 200.h),
        child: isScrollable ? SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      title,
                      style: Get.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                    ),
                  ),
                  CircleAvatar(
                    backgroundColor: Get.theme.colorScheme.secondaryContainer,
                    child: IconButton(
                      onPressed: () {
                        if (onBack != null) {
                          onBack!();
                          KeyboardUtils.hideKeyboard();
                        } else {
                          Get.back();
                          KeyboardUtils.hideKeyboard();
                        }
                      },
                      icon: const Icon(Icons.close),
                    ),
                  ),
                ],
              ),
              ...children,
            ],
          ),
        ) : Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: Text(
                    title,
                    style: Get.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                  ),
                ),
                CircleAvatar(
                  backgroundColor: Get.theme.colorScheme.secondaryContainer,
                  child: IconButton(
                    onPressed: () {
                      if (onBack != null) {
                        onBack!();
                        KeyboardUtils.hideKeyboard();
                      } else {
                        Get.back();
                        KeyboardUtils.hideKeyboard();
                      }
                    },
                    icon: const Icon(Icons.close),
                  ),
                ),
              ],
            ),
            ...children,
          ],
        ),
      ),
    );
  }
}
