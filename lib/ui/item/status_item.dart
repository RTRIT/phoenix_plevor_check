import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class StatusItem extends StatelessWidget {
  const StatusItem(
      {super.key,
      this.status,
      this.count,
      this.color,
      this.countColor,
      this.onTap});

  final String? status;
  final String? count;
  final Color? color;
  final Color? countColor;
  final Function? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(8.r),
      onTap: () {
        onTap?.call();
      },
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 8.w),
        width: Get.width,
        decoration: BoxDecoration(
          color: color ?? Theme.of(context).colorScheme.primary,
          borderRadius: BorderRadius.circular(8.r),
        ),
        child: Column(
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                status ?? 'status',
                textAlign: TextAlign.left,
                style: Theme.of(context).textTheme.headlineLarge,
              ),
            ),
            Text(
              count ?? '',
              style: Theme.of(context)
                  .textTheme
                  .headlineLarge
                  ?.merge(TextStyle(color: countColor ?? Colors.black)),
            ).animate().fade(duration: const Duration(seconds: 1)),
          ],
        ),
      ).animate().slide(duration: const Duration(milliseconds: 300)),
    );
  }
}
