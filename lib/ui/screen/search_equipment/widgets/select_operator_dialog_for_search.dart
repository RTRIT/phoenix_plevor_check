//Search Operator Dialog

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:phoenix_plevor_check/ui/component/component_input.dart';
import 'package:phoenix_plevor_check/ui/screen/search_equipment/search_equipment_controller.dart';

class SelectOperatorDialogForSearch
    extends GetWidget<SearchEquipmentController> {
  const SelectOperatorDialogForSearch({super.key});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      //full width
      insetPadding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Gap(8.h),
          Padding(
            padding: EdgeInsets.only(left: 8.w, right: 8.w),
            child: Row(
              children: [
                Text(
                  'K_57'.tr,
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
          ),
          Gap(8.h),
          Padding(
            padding: EdgeInsets.only(left: 8.w, right: 8.w),
            child: ComponentInput(
              controller: controller.binding.searchOperatorController,
              leading: IconButton(
                onPressed: () {
                  controller.searchOperator();
                },
                icon: const Icon(Icons.search),
              ),
              onSubmit: (value) {
                controller.searchOperator();
              },
              trailing: IconButton(
                onPressed: () {
                  controller.binding.searchOperatorController.clear();
                },
                icon: const Icon(Icons.close),
              ),
              textInputAction: TextInputAction.search,
            ),
          ),
          Gap(8.h),
          // choosing options (search by person name or position) checkbox
          Row(
            children: [
              Obx(() {
                return Checkbox(
                  value: controller.binding.isSearchByPersonName.value,
                  onChanged: (value) {
                    controller.binding.isSearchByPersonName.value =
                        value ?? false;
                    if (value == true) {
                      controller.binding.isSearchByPosition.value = false;
                    }
                  },
                );
              }),
              Text('K_66'.tr),
            ],
          ),
          Gap(4.h),
          Row(
            children: [
              Obx(() {
                return Checkbox(
                  value: controller.binding.isSearchByPosition.value,
                  onChanged: (value) {
                    controller.binding.isSearchByPosition.value =
                        value ?? false;
                    if (value == true) {
                      controller.binding.isSearchByPersonName.value = false;
                    }
                  },
                );
              }),
              Text('K_67'.tr),
            ],
          ),
          Gap(8.h),
          Obx(() {
            if (controller.binding.isSearchByPersonName.value) {
              return Flexible(
                child: Scrollbar(
                  child: Container(
                    color: Get.theme.colorScheme.primaryContainer,
                    child: ListView.separated(
                        padding: EdgeInsets.zero,
                        itemCount: controller.binding.filterHR.length,
                        itemBuilder: (ctx, index) {
                          var hr = controller.binding.filterHR[index];
                          return ListTile(
                            visualDensity: const VisualDensity(
                                horizontal: 0, vertical: -2),
                            title: Text(hr.name ?? ''),
                            onTap: () {
                              controller.selectOperator(person: hr);
                            },
                          );
                        },
                        separatorBuilder: (ctx, index) {
                          return const Divider();
                        }),
                  ),
                ),
              );
            }
            if (controller.binding.isSearchByPosition.value) {
              return Flexible(
                child: Scrollbar(
                  child: Container(
                    color: Get.theme.colorScheme.primaryContainer,
                    child: ListView.separated(
                        padding: EdgeInsets.zero,
                        itemCount: controller.binding.filterPosition.length,
                        itemBuilder: (ctx, index) {
                          var position =
                              controller.binding.filterPosition[index];
                          return ListTile(
                            title: Padding(
                              padding: EdgeInsets.only(
                                  left: position.getLeftPadding()),
                              child: Text(position.getDisplayName()),
                            ),
                            onTap: () {
                              controller.selectOperator(position: position);
                            },
                          );
                        },
                        separatorBuilder: (ctx, index) {
                          return const Divider();
                        }),
                  ),
                ),
              );
            }
            return SizedBox(
              height: Get.height * 0.5,
            );
          }),
        ],
      ),
    );
  }
}
