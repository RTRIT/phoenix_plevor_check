import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class SettingBlockWidget extends StatelessWidget {
  const SettingBlockWidget(
      {super.key, required this.label, required this.child,this.icon});

  final String label;
  final Widget child;
  final Widget? icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.0.w, vertical: 8.0.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                label,
                style: Get.textTheme.titleLarge
                    ?.copyWith(color: Get.theme.colorScheme.primary),
              ),
              icon ?? const SizedBox(),
            ],
          ),
          Gap(12.h),
          child,
          const Divider(),
        ],
      ),
    );
  }
}
