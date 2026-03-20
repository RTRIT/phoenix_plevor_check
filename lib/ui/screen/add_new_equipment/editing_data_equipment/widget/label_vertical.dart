import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class LabelVertical extends StatelessWidget {
  final String label;
  final List<Widget>? children;
  final String? selectedValue;
  final bool isRequired;

  const LabelVertical({
    super.key,
    required this.label,
    this.children,
    required this.isRequired,
    this.selectedValue,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              label,
              style: Get.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
            if (isRequired)
              Text(
                ' *',
                style: Get.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.bold, color: Colors.red),
              ),
          ],
        ),
        if (children != null) SizedBox(height: 8.h),
        if (children != null) ...?children,
        if (selectedValue != null)
          Padding(
            padding: EdgeInsets.only(left: 8.w, top: 8.h, bottom: 8.h),
            child: Text(
              selectedValue ?? '',
              style: Get.textTheme.bodyLarge?.copyWith(color: Colors.black54),
            ),
          ),
      ],
    );
  }
}
