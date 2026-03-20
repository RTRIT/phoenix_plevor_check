import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:phoenix_plevor_check/domain/equipment_repository.dart';
import 'package:phoenix_plevor_check/model/equipment/job_action_model.dart';
import 'package:phoenix_plevor_check/ui/component/component_button.dart';
import 'package:phoenix_plevor_check/utils/dialog/complete_job_dialog/form_item_widget.dart';

import 'complete_job_dialog_controller.dart';

class CompleteJobDialog extends StatelessWidget {
  final JobAction jobAction;

  const CompleteJobDialog({super.key, required this.jobAction});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<CompleteJobDialogController>(
      init: CompleteJobDialogController(
          jobAction: jobAction, repository: Get.find<EquipmentRepository>()),
      builder: (CompleteJobDialogController controller) {
        return Obx(() {
          return Dialog(
            clipBehavior: Clip.antiAlias,
            insetPadding: EdgeInsets.all(16.w),
            child: controller.isLoading.value
                ? SizedBox(
                    height: 100.h,
                    width: 100.w,
                    child: const Center(
                      child: CircularProgressIndicator(),
                    ),
                  )
                : Container(
                    padding: EdgeInsets.all(8.w),
                    constraints: BoxConstraints(minHeight: 200.h),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Text(
                              'K_81'.tr,
                              style: Get.textTheme.titleLarge
                                  ?.copyWith(fontWeight: FontWeight.bold),
                            ),
                            const Spacer(),
                            CircleAvatar(
                              backgroundColor:
                                  Get.theme.colorScheme.secondaryContainer,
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
                          controller.completeJobForm.value?.title ?? '',
                          style: Get.textTheme.bodyLarge
                              ?.copyWith(fontWeight: FontWeight.bold),
                        ),
                        // MAP FIELDS:
                        const Divider(),
                        Flexible(
                          child: ListView.separated(
                            padding: EdgeInsets.zero,
                            itemBuilder: (ctx, index) {
                              // final item = controller.completeJobForm.value?.form?[index] ?? FormModel();
                              return FormItemWidget(index: index);
                            },
                            separatorBuilder: (ctx, index) {
                              return const Divider();
                            },
                            itemCount: controller
                                    .completeJobForm.value?.form?.length ??
                                0,
                          ),
                        ),
                        Row(
                          children: [
                            Expanded(
                              child: ComponentButton(
                                isFullWidth: true,
                                text: 'K_64'.tr,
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
                                text: 'K_65'.tr,
                                onTap: () async {
                                  controller.nextToDescription();
                                },
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
          );
        });
      },
    );
  }
}
