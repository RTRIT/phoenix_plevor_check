import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:phoenix_plevor_check/model/equipment/complete/complete_job_form_model.dart';
import 'package:phoenix_plevor_check/ui/component/component_button.dart';
import 'package:phoenix_plevor_check/utils/dialog/complete_job_dialog/complete_job_dialog_controller.dart';

class FinalConfirmCompleteJobDialog extends StatelessWidget {
  const FinalConfirmCompleteJobDialog(
      {super.key, required this.model, required this.controller});

  final CompleteJobFormModel model;
  final CompleteJobDialogController controller;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      clipBehavior: Clip.antiAlias,
      insetPadding: EdgeInsets.all(16.w),
      child: Padding(
        padding: EdgeInsets.all(8.0.w),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    'K_81'.tr,
                    style: Get.textTheme.titleLarge
                        ?.copyWith(fontWeight: FontWeight.bold),
                  ),
                  const Spacer(),
                  CircleAvatar(
                    backgroundColor: Get.theme.colorScheme.secondaryContainer,
                    child: IconButton(
                      onPressed: () {
                        Get.back();
                      },
                      icon: const Icon(Icons.close),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                model.title ?? '',
                style: Get.textTheme.bodyLarge
                    ?.copyWith(fontWeight: FontWeight.bold),
                textAlign: TextAlign.start,
              ),
              Gap(24.w),
              Text(
                'K_86'.tr,
                style: Get.textTheme.titleMedium
                    ?.copyWith(fontWeight: FontWeight.normal),
                textAlign: TextAlign.start,
              ),
              Gap(24.w),
              Row(
                children: [
                  Expanded(
                    child: ComponentButton(
                      isFullWidth: true,
                      text: 'K_85'.tr,
                      isGrey: true,
                      onTap: () async {
                        Get.back();
                      },
                    ),
                  ),
                  Gap(24.w),
                  Expanded(
                    child: ComponentButton(
                      isFullWidth: true,
                      text: 'K_84'.tr,
                      onTap: () async {
                        controller.completeJob();
                      },
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
