import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:phoenix_plevor_check/model/equipment/history_model.dart';
import 'package:phoenix_plevor_check/ui/component/component_header_title.dart';
import 'package:phoenix_plevor_check/ui/component/component_space.dart';
import 'package:phoenix_plevor_check/ui/item/history_item.dart';

class EquipmentHistoriesWidget extends StatelessWidget {
  const EquipmentHistoriesWidget({
    super.key,
    this.histories,
  });

  final List<HistoryModel>? histories;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(8.w),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ComponentHeaderTitle(text: 'K_42'.tr.toUpperCase()),
            ComponentSpace(16.h),
            ListView.separated(
              physics: const NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              itemBuilder: (c, i) {
                var item = histories?.elementAt(i) ?? HistoryModel();
                return HistoryItem(item: item);
              },
              separatorBuilder: (c, i) {
                return SizedBox(height: 16.h);
              },
              itemCount: histories?.length ?? 0,
            ),
            const Gap(kToolbarHeight * 2),
          ],
        ),
      ),
    );
  }
}
