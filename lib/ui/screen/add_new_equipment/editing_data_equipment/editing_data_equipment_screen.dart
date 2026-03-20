import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:phoenix_plevor_check/model/equipment/complete/form_model.dart';
import 'package:phoenix_plevor_check/model/equipment/complete/form_value.dart';
import 'package:phoenix_plevor_check/ui/component/app_cached_image_network.dart';
import 'package:phoenix_plevor_check/ui/component/component_button.dart';
import 'package:phoenix_plevor_check/ui/screen/add_new_equipment/editing_data_equipment/widget/form_edit_item_widget.dart';
import 'package:phoenix_plevor_check/ui/screen/add_new_equipment/editing_data_equipment/widget/photo_dialog.dart';
import 'package:phoenix_plevor_check/utils/dialog/confirm_dialog.dart';
import 'package:phoenix_plevor_check/utils/keyboard/keyboard_utils.dart';

import 'editing_data_equipment_controller.dart';

class EditingDataEquipmentScreen
    extends GetWidget<EditingDataEquipmentController> {
  const EditingDataEquipmentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Get.theme.secondaryHeaderColor,
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new),
          onPressed: () {
            controller.saveTextsTemporary();
            Get.back(result: controller.binding.forms);
          },
        ),
        title: Text('K_116'.tr),
      ),
      body: Obx(() {
        return Column(
          children: [
            Expanded(
              child: Scrollbar(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      Stack(
                        children: [
                          AppCachedNetworkImage(
                            imageUrl: controller.binding.photoValue.value?.value
                                    ?.firstOrNull?.value ??
                                '',
                          ),
                          Positioned(
                            right: 0,
                            bottom: 0,
                            child: buildEditPhoto(),
                          ),
                        ],
                      ),
                      ListView.separated(
                        shrinkWrap: true,
                        padding: EdgeInsets.zero,
                        physics: const NeverScrollableScrollPhysics(),
                        addAutomaticKeepAlives: true,
                        itemBuilder: (ctx, index) {
                          var form = controller.binding.forms[index];
                          if (form.formType == FormType.photo)
                            return const SizedBox.shrink();
                          if (form.name == "linkedio")
                            return const SizedBox.shrink();
                          if (form.name == "properties")
                            return const SizedBox.shrink();
                          return Container(
                            padding: EdgeInsets.symmetric(
                                vertical: 20.h, horizontal: 20.w),
                            color: Get.theme.secondaryHeaderColor,
                            child: FormEditItemWidget(
                              item: form,
                            ),
                          );
                        },
                        itemCount: controller.binding.forms.length,
                        separatorBuilder: (ctx, index) {
                          var form = controller.binding.forms[index];
                          if (form.name == "linkedio")
                            return const SizedBox.shrink();
                          if (form.name == "properties")
                            return const SizedBox.shrink();
                          if (form.formType == FormType.photo)
                            return const SizedBox.shrink();
                          return const Divider(
                            height: 0,
                            thickness: 1.5,
                          );
                        },
                      ),
                      const Gap(kToolbarHeight),
                    ],
                  ),
                ),
              ),
            ),
            Container(
              color: Colors.transparent,
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: ComponentButton(
                isFullWidth: true,
                onTap: () {
                  Get.dialog(
                    ConfirmDialog(
                      title: 'K_120'.tr,
                      content: 'K_121'.tr,
                      onConfirm: () {
                        controller.saveData();
                      },
                      onCancel: () {
                        KeyboardUtils.hideKeyboard();
                      },
                    ),
                  );
                },
                text: 'K_72'.tr,
              ),
            ),
            Gap(20.h),
          ],
        );
      }),
    );
  }

  InkWell buildEditPhoto() {
    return InkWell(
      onTap: () async {
        List<FormValue>? values = await Get.dialog(
          PhotoDialog(
            title: controller.binding.photoValue.value?.title ?? '',
            values: controller.binding.photoValue.value?.value ?? [],
            selectedIds:
                controller.binding.photoValue.value?.selectedResponse ?? [],
            controller: controller.photoDialogController,
          ),
        );
        if (values != null) {
          controller.binding.photoValue.value?.value = values;
          Get.forceAppUpdate();
        }
      },
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Get.theme.colorScheme.secondaryContainer.withOpacity(0.8),
        ),
        child: Icon(
          Icons.edit,
          color: Get.theme.colorScheme.primary,
        ),
      ),
    );
  }
}
