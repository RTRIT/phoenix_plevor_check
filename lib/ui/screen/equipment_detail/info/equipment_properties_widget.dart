import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:phoenix_plevor_check/model/equipment/property_model.dart';
import 'package:phoenix_plevor_check/ui/component/component_header_title.dart';
import 'package:phoenix_plevor_check/ui/component/component_space.dart';
import 'package:phoenix_plevor_check/ui/item/property_item.dart';

class EquipmentPropertiesWidget extends StatelessWidget {
  const EquipmentPropertiesWidget({super.key, this.properties});

  final List<PropertyModel>? properties;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(8.w),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ComponentHeaderTitle(text: 'K_40'.tr.toUpperCase()),
            ComponentSpace(16.h),
            ListView.separated(
              physics: const NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              itemBuilder: (c, i) {
                var item = properties?.elementAt(i) ?? PropertyModel();
                return PropertyItem(item: item);
              },
              separatorBuilder: (c, i) {
                return SizedBox(height: 16.h);
              },
              itemCount: properties?.length ?? 0,
            ),
            const Gap(kToolbarHeight * 2),
          ],
        ),
      ),
    );
  }
}
