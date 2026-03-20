import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:phoenix_plevor_check/model/equipment/job_action_model.dart';
import 'package:phoenix_plevor_check/model/equipment/job_model.dart';
import 'package:phoenix_plevor_check/ui/component/component_button.dart';
import 'package:phoenix_plevor_check/ui/screen/equipment_detail/index/equipment_detail_controller.dart';
import 'package:phoenix_plevor_check/utils/dialog/adjust_interval/adjust_interval_dialog.dart';
import 'package:phoenix_plevor_check/utils/dialog/complete_job_dialog/complete_job_dialog.dart';
import 'package:phoenix_plevor_check/utils/dialog/confirm_dialog.dart';
import 'package:phoenix_plevor_check/utils/extension/string_extension.dart';

class JobActionsDialog extends GetWidget<EquipmentDetailController> {
  final JobModel job;

  const JobActionsDialog({super.key, required this.job});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: Padding(
        padding: EdgeInsets.all(8.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'K_39'.tr,
              style: Get.textTheme.titleLarge
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
            Gap(8.h),
            ListView.separated(
              shrinkWrap: true,
              itemBuilder: (context, index) {
                var action = job.action?.elementAt(index) ?? JobAction();
                return buildItem(context: context, action: action);
              },
              separatorBuilder: (context, index) {
                return Gap(8.h);
              },
              itemCount: job.action?.length ?? 0,
            ),
            Gap(8.h),
            ComponentButton(
              text: 'K_38'.tr,
              onTap: () {
                Get.back();
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget buildItem({required BuildContext context, required JobAction action}) {
    switch (action.name) {
      case 'createjob':
        return buildListTile(
          context: context,
          action: action,
          onTap: () {
            Get.back();
            Get.dialog(
              ConfirmDialog(
                title: action.title ?? '',
                content: 'K_75'.tr,
                onConfirm: () {
                  Get.back();
                  controller.executeAction(
                      jobId: action.jobId ?? '', action: action.name ?? '');
                },
              ),
            );
          },
        );
      case 'completejob':
        return buildListTile(
          context: context,
          action: action,
          onTap: () {
            Get.back();
            Get.dialog(
              CompleteJobDialog(jobAction: action),
            );
          },
        );
      case 'adjustinterval':
        return buildListTile(
          context: context,
          action: action,
          onTap: () {
            Get.back();
            Get.dialog(
              AdjustIntervalDialog(
                title: action.title ?? '',
                jobId: action.jobId ?? '',
                job: job,
              ),
            );
          },
        );
      case 'adjustduedate':
        return buildListTile(
          context: context,
          action: action,
          onTap: () async {
            Get.back();
            //show date picker
            var date = await showDatePicker(
              context: context,
              firstDate: DateTime(2000),
              lastDate: DateTime(DateTime.now().year + 100),
              initialDate: job.duedate,
            );

            if (date != null) {
              controller.adjustDueDate(
                jobId: action.jobId ?? '',
                date: date,
              );
            }
          },
        );
      case 'inactivejob':
        return buildListTile(
          context: context,
          action: action,
          onTap: () async {
            Get.back();
            Get.dialog(
              ConfirmDialog(
                title: action.title ?? '',
                content: 'K_155'.hardCode(),
                onConfirm: () {
                  Get.back();
                  controller.createPendingJob(jobId: action.jobId ?? '');
                },
              ),
            );
          },
        );
      default:
        return const SizedBox();
    }
  }

  ListTile buildListTile({
    required BuildContext context,
    required JobAction action,
    VoidCallback? onTap,
  }) {
    return ListTile(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.r)),
      tileColor: Theme.of(context).secondaryHeaderColor,
      title: Text(action.title ?? ''),
      onTap: onTap,
    );
  }
}
