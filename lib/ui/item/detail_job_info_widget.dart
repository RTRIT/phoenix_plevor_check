import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:phoenix_plevor_check/model/equipment/job_model.dart';
import 'package:phoenix_plevor_check/ui/component/component_button.dart';
import 'package:phoenix_plevor_check/ui/component/component_divider.dart';
import 'package:phoenix_plevor_check/ui/component/component_space.dart';
import 'package:phoenix_plevor_check/ui/item/detail_lable_info_item.dart';
import 'package:phoenix_plevor_check/utils/dialog/job_actions_dialog.dart';
import 'package:phoenix_plevor_check/utils/enum/equipment_status.dart';
import 'package:phoenix_plevor_check/utils/extension/datetime_extension.dart';
import 'package:phoenix_plevor_check/utils/extension/string_extension.dart';
import 'package:phoenix_plevor_check/utils/log/my_logger.dart';
import 'package:phoenix_plevor_check/utils/styles/app_styles.dart';

class DetailJobInfoWidget extends StatelessWidget {
  const DetailJobInfoWidget({super.key, required this.job});

  final JobModel job;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Gap(8.h),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 8.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'K_17'.tr,
                style: Get.textTheme.bodyLarge?.merge(
                  AppStyles.getTextStyle(
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
              ),
              ComponentSpace(8.h),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(job.name ?? '',
                        style: Get.textTheme.bodyLarge
                            ?.copyWith(fontWeight: FontWeight.bold)),
                  ),
                  if (job.action?.isNotEmpty == true)
                    Padding(
                      padding: EdgeInsets.only(left: 8.w),
                      child: ComponentButton(
                        text: 'K_39'.tr,
                        onTap: () {
                          //Show actions dialog
                          MyLogger.d("show");
                          Get.dialog(
                            JobActionsDialog(job: job),
                          );
                        },
                      ),
                    ),
                ],
              ),
              ComponentDivider(color: Colors.grey, thickness: 0.3.h)
            ],
          ),
        ),
        DetailLabelInfoItem(
          label: 'K_37'.tr,
          value: job.duedate?.toFormatString() ?? '',
          trailing: CircleAvatar(
            backgroundColor: job.status?.equipmentStatus.color,
            radius: 8.w,
          ),
        ),
        Gap(8.h),
        DetailLabelInfoItem(
          label: 'K_153'.hardCode(),
          value: job.interval ?? '',
        ),
        Gap(8.h),
        DetailLabelInfoItem(
          label: 'K_154'.hardCode(),
          value: job.implementation ?? '',
        ),
      ],
    );
  }
}
