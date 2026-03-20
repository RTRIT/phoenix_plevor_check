import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:phoenix_plevor_check/model/equipment/equipment_detail_model.dart';
import 'package:phoenix_plevor_check/model/equipment/job_model.dart';
import 'package:phoenix_plevor_check/ui/component/component_space.dart';
import 'package:phoenix_plevor_check/ui/item/detail_job_info_widget.dart';

class EquipmentJobsWidget extends StatelessWidget {
  const EquipmentJobsWidget({super.key, required this.model});

  final EquipmentDetailModel? model;

  @override
  Widget build(BuildContext context) {
    if (model == null) {
      return const SizedBox.shrink();
    }
    return Container(
      color: Colors.grey[100],
      padding: EdgeInsets.all(8.0.w),
      child: SingleChildScrollView(
        child: Column(
          children: [
            ComponentSpace(16.h),
            ListView.separated(
              padding: EdgeInsets.zero,
              physics: const NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              itemBuilder: (context, index) {
                var job = model?.job?.elementAt(index) ?? JobModel();
                return DetailJobInfoWidget(job: job);
              },
              separatorBuilder: (context, index) {
                return const Divider();
              },
              itemCount: model?.job?.length ?? 0,
            ),
            Gap(100.h),
          ],
        ),
      ),
    );
  }
}
