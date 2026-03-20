import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:phoenix_plevor_check/ui/component/component_button.dart';
import 'package:phoenix_plevor_check/ui/component/component_input.dart';
import 'package:phoenix_plevor_check/ui/screen/add_new_equipment/select_basic_info/widgets/image_selection.dart';
import 'package:phoenix_plevor_check/ui/screen/add_new_equipment/select_basic_info/widgets/label_component.dart';
import 'package:phoenix_plevor_check/utils/app_validator/app_validator.dart';

import 'select_basic_info_controller.dart';

class SelectBasicInfoScreen extends GetWidget<SelectBasicInfoController> {
  const SelectBasicInfoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('K_110'.tr),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Form(
            key: controller.formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Gap(20.h),
                LabelComponent(
                  label: 'K_18'.tr,
                  child: Obx(() {
                    return Text(
                      controller.binding.wizard.value?.name ?? '',
                      style: Get.theme.textTheme.bodyLarge,
                    );
                  }),
                ),
                LabelComponent(
                  label: 'K_111'.tr,
                  child: ComponentInput(
                    label: 'K_17'.tr,
                    controller: controller.binding.nameController,
                    validator: (value) {
                      return AppValidator.validateRequired(value);
                    },
                  ),
                ),
                LabelComponent(
                  label: 'K_112'.tr,
                  child: ComponentInput(
                    label: 'K_29'.tr,
                    controller: controller.binding.codeController,
                    validator: (value) {
                      return AppValidator.validateRequired(value);
                    },
                  ),
                ),
                Obx(() {
                  return LabelComponent(
                    label: 'K_113'.tr,
                    child: Align(
                      alignment: Alignment.center,
                      child: controller.binding.wizard.value!.photos!.isEmpty
                          ? Text(
                              'K_114'.tr,
                              style: Get.theme.textTheme.bodyMedium
                                  ?.copyWith(color: Colors.black54),
                            )
                          : Align(
                              alignment: Alignment.topLeft,
                              child: Wrap(
                                spacing: 10.w,
                                runSpacing: 10.h,
                                children: [
                                  ...controller.binding.wizard.value?.photos
                                          ?.map((e) {
                                        return ImageSelection(
                                          photo: e,
                                          isSelected: controller.binding
                                                  .selectedPhoto.value ==
                                              e,
                                          onSelected: (value) {
                                            controller.binding.selectedPhoto
                                                .value = value;
                                          },
                                        );
                                      }).toList() ??
                                      [],
                                ],
                              ),
                            ),
                    ),
                  );
                }),
                Align(
                  alignment: Alignment.centerRight,
                  child: ComponentButton(
                    text: 'K_65'.tr.toUpperCase(),
                    onTap: () {
                      controller.saveWizardInfo();
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
