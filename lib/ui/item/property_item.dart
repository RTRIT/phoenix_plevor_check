import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:phoenix_plevor_check/model/equipment/properties_detail_model.dart';
import 'package:phoenix_plevor_check/model/equipment/property_model.dart';
import 'package:phoenix_plevor_check/ui/component/component_divider.dart';
import 'package:phoenix_plevor_check/ui/component/component_space.dart';
import 'package:phoenix_plevor_check/utils/styles/app_styles.dart';

class PropertyItem extends StatelessWidget {
  const PropertyItem({super.key, required this.item});

  final PropertyModel item;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).secondaryHeaderColor,
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(color: Theme.of(context).dividerColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ExpansionTile(
            expandedCrossAxisAlignment: CrossAxisAlignment.start,
            expandedAlignment: Alignment.topLeft,
            title: Text(
              item.title ?? '',
              style: Get.textTheme.bodyLarge,
            ),
            children: item.value?.map((e) => PropertiesDetailItem(model: e)).toList() ?? [],
          ),
        ],
      ),
    );
  }
}

class PropertiesDetailItem extends StatelessWidget {
  const PropertiesDetailItem({super.key, required this.model});

  final PropertiesDetailModel? model;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            model?.name ?? '',
            style: AppStyles.getTextStyle(fontWeight: FontWeight.bold),
          ),
          ComponentSpace(8.h),
          Text(
            model?.getTextDisplay() ?? '',
            style: AppStyles.getTextStyle(),
          ),
          ComponentDivider(height: 4.h),
        ],
      ),
    );
  }
}
