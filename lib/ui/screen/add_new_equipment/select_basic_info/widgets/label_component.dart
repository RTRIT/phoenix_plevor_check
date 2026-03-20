import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class LabelComponent extends StatelessWidget {
  final String label;
  final Widget child;

  const LabelComponent({super.key, required this.label, required this.child});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: Get.theme.textTheme.titleLarge,
        ),
        Gap(8.h),
        child,
        Gap(20.h),
      ],
    );
  }
}