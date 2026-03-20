import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:phoenix_plevor_check/ui/component/component_divider.dart';
import 'package:phoenix_plevor_check/ui/component/component_space.dart';
import 'package:phoenix_plevor_check/utils/styles/app_styles.dart';

class DetailLabelInfoItem extends StatelessWidget {
  const DetailLabelInfoItem({
    super.key,
    this.label,
    this.value,
    this.isBold = false,
    this.trailing,
  });

  final String? label;
  final String? value;
  final bool isBold;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 8.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label == null ? '' : '$label: ',
            style: Get.textTheme.bodyLarge?.merge(
              AppStyles.getTextStyle(
                fontWeight: FontWeight.bold,
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
          ),
          ComponentSpace(8.h),
          Row(
            children: [
              Expanded(
                child: Text(
                  value ?? '',
                  style: Get.textTheme.bodyLarge?.copyWith(
                    fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
                  ),
                ),
              ),
              trailing ?? const SizedBox.shrink(),
            ],
          ),
          ComponentDivider(color: Colors.grey, thickness: 0.3.h)
        ],
      ),
    );
  }
}
