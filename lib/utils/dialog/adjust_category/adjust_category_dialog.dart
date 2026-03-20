import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:phoenix_plevor_check/ui/component/component_input.dart';
import 'package:phoenix_plevor_check/ui/component/component_space.dart';
import 'package:phoenix_plevor_check/ui/screen/equipment_detail/index/equipment_detail_controller.dart';
import 'package:phoenix_plevor_check/utils/dialog/confirm_dialog.dart';

class AdjustCategoryDialog extends GetWidget<EquipmentDetailController> {
  const AdjustCategoryDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      clipBehavior: Clip.antiAlias,
      insetPadding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Container(
        constraints: BoxConstraints(minHeight: 200.h),
        child: Padding(
          padding: EdgeInsets.only(left: 8.w, right: 8.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: 8),
              Row(
                children: [
                  Text(
                    'K_106'.tr,
                    style: Get.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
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
              Row(
                children: [
                  Expanded(
                    child: ComponentInput(
                      label: 'K_12'.tr,
                      controller: controller.binding.searchCategoryController,
                      textInputAction: TextInputAction.search,
                      onSubmit: (value) {
                        controller.searchCategory();
                      },
                      trailing: IconButton(
                        onPressed: () {
                          controller.binding.searchCategoryController.clear();
                          controller.resetData();
                        },
                        icon: const Icon(Icons.close),
                      ),
                    ),
                  ),
                  ComponentSpace(8.w),
                  Container(
                    decoration: BoxDecoration(
                      color: Theme.of(context).primaryColor,
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    child: IconButton(
                        onPressed: () {
                          controller.searchCategory();
                        },
                        icon: const Icon(
                          Icons.search,
                          color: Colors.white,
                        )),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Obx(() {
                return Container(
                  color: Get.theme.colorScheme.primaryContainer,
                  child: ListView.separated(
                    shrinkWrap: true,
                    padding: EdgeInsets.zero,
                    itemCount: controller.binding.searchedCategories.length,
                    itemBuilder: (ctx, index) {
                      var item = controller.binding.searchedCategories[index];
                      return ListTile(
                        title: Text(item.name ?? ''),
                        onTap: () {
                          Get.dialog(ConfirmDialog(
                            title: 'K_106'.tr,
                            content: 'K_107'.tr,
                            onConfirm: () {
                              controller.adjustCategory(categoryId: item.id ?? '');
                            },
                          ));
                        },
                      );
                    },
                    separatorBuilder: (BuildContext context, int index) {
                      return const Divider();
                    },
                  ),
                );
              })
            ],
          ),
        ),
      ),
    );
  }
}
