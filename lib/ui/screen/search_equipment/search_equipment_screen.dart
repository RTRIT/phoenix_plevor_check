import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:loadmore/loadmore.dart';
import 'package:molten_navigationbar_flutter/molten_navigationbar_flutter.dart';
import 'package:phoenix_plevor_check/ui/component/component_divider.dart';
import 'package:phoenix_plevor_check/ui/component/component_input.dart';
import 'package:phoenix_plevor_check/ui/component/component_space.dart';
import 'package:phoenix_plevor_check/ui/item/equipment_list_item.dart';
import 'package:phoenix_plevor_check/ui/screen/search_equipment/widgets/select_operator_dialog_for_search.dart';
import 'package:phoenix_plevor_check/ui/widget/loadmore_delegate_widget.dart';

import 'search_equipment_controller.dart';

class SearchEquipmentScreen extends GetWidget<SearchEquipmentController> {
  const SearchEquipmentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('K_46'.tr),
      ),
      body: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: ComponentInput(
                    label: 'K_12'.tr,
                    controller: controller.binding.searchController,
                    textInputAction: TextInputAction.search,
                    onSubmit: (value) {
                      controller.clearData();
                      controller.searchEquipment();
                    },
                    trailing: IconButton(
                      onPressed: () {
                        controller.binding.searchController.clear();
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
                        controller.clearData();
                        controller.searchEquipment();
                      },
                      icon: const Icon(
                        Icons.search,
                        color: Colors.white,
                      )),
                ),
              ],
            ),
            Gap(4.h),
            TextButton(
              onPressed: () async {
                await controller.getOperators();
                //show select operator:
                Get.dialog(
                  const SelectOperatorDialogForSearch(),
                );
              },
              child: Text(
                'K_94'.tr,
                style: Get.theme.textTheme.bodyLarge!.copyWith(
                  color: Get.theme.colorScheme.primary,
                ),
              ),
            ),
            Gap(4.h),
            Obx(() {
              String resultFound = "0";
              if (controller.binding.bottomNavIndex.value == 0) {
                resultFound = controller.binding.resultFoundActive.value ?? '0';
              } else {
                resultFound =
                    controller.binding.resultFoundArchieved.value ?? '0';
              }

              return Row(
                children: [
                  Expanded(
                    child: Text(
                      '${'K_47'.tr} $resultFound',
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  Text('K_48'.tr),
                  buildSortByNameOrCode(),
                  Gap(16.w),
                  OutlinedButton(
                    onPressed: () {
                      controller.binding.isAscending.value =
                          !controller.binding.isAscending.value;
                      controller.sortByAlphabet();
                    },
                    child: Row(
                      children: [
                        const Icon(Icons.sort_by_alpha),
                        AnimatedSwitcher(
                          duration: const Duration(milliseconds: 0),
                          child: controller.binding.isAscending.value
                              ? const Icon(
                                  Icons.arrow_upward,
                                  key: ValueKey('up'),
                                )
                              : const Icon(
                                  Icons.arrow_downward,
                                  key: ValueKey('down'),
                                ),
                        ),
                      ],
                    ),
                  ),
                ],
              );
            }),
            Gap(16.h),
            Expanded(
              child: Obx(() {
                return IndexedStack(
                  index: controller.binding.bottomNavIndex.value,
                  children: [
                    buildActiveList(),
                    buildArchievedList(),
                  ],
                );
              }),
            )
          ],
        ),
      ),
      extendBody: true,
      bottomNavigationBar: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        mainAxisSize: MainAxisSize.min,
        children: [
          Obx(() {
            return MoltenBottomNavigationBar(
              curve: Curves.fastEaseInToSlowEaseOut,
              domeCircleColor: Get.theme.canvasColor,
              barColor: Get.theme.colorScheme.primary,
              domeHeight: 25,
              barHeight: 60,
              tabs: [
                MoltenTab(
                  icon: Icon(
                    Icons.list,
                    color: Get.theme.colorScheme.inversePrimary,
                  ),
                  title: Text(
                    'K_49'.tr,
                    style:
                        TextStyle(color: Get.theme.colorScheme.inversePrimary),
                  ),
                ),
                MoltenTab(
                  icon: Icon(
                    Icons.archive,
                    color: Get.theme.colorScheme.inversePrimary,
                  ),
                  title: Text(
                    'K_50'.tr,
                    style:
                        TextStyle(color: Get.theme.colorScheme.inversePrimary),
                  ),
                ),
              ],
              selectedIndex: controller.binding.bottomNavIndex.value,
              onTabChange: (int index) {
                controller.binding.bottomNavIndex.value = index;
              },
            );
          }),
          Container(
            height: 16.h,
            color: Theme.of(context).primaryColor,
          ),
        ],
      ),
    );
  }

  Widget buildArchievedList() {
    return Obx(() {
      return LoadMore(
        isFinish: !controller.binding.hasNextPageArchievedPage,
        onLoadMore: controller.loadMoreArchieved,
        whenEmptyLoad: false,
        delegate: const LoadMoreDelegateWidget(),
        child: ListView.separated(
          shrinkWrap: true,
          itemBuilder: (c, i) {
            var item = controller.binding.archievedEquipments[i];
            return EquipmentListItem(
                item: item,
                status: item.equipmentStatus,
                onTap: () {
                  if (item.id != null) {
                    controller.onItemTap(id: item.id!);
                  }
                });
          },
          separatorBuilder: (i, c) {
            return const ComponentDivider(
              thickness: 0.3,
            );
          },
          itemCount: controller.binding.archievedEquipments.length,
        ),
      );
    });
  }

  Widget buildActiveList() {
    return Obx(() {
      return LoadMore(
        isFinish: !controller.binding.hasNextPageActiveList,
        onLoadMore: controller.loadMoreActive,
        whenEmptyLoad: false,
        delegate: const LoadMoreDelegateWidget(),
        child: ListView.separated(
          shrinkWrap: true,
          itemBuilder: (c, i) {
            var item = controller.binding.activeEquipments[i];
            return EquipmentListItem(
                item: item,
                status: item.equipmentStatus,
                onTap: () {
                  if (item.id != null) {
                    controller.onItemTap(id: item.id!);
                  }
                });
          },
          separatorBuilder: (i, c) {
            return const ComponentDivider(
              thickness: 0.3,
            );
          },
          itemCount: controller.binding.activeEquipments.length,
        ),
      );
    });
  }

  DropdownButton2<String> buildSortByNameOrCode() {
    return DropdownButton2<String>(
      isExpanded: true,
      isDense: true,
      customButton: Text(controller.binding.sortBy.value),
      dropdownStyleData: DropdownStyleData(
        width: 100.w,
      ),
      value: controller.binding.sortBy.value,
      onChanged: (String? newValue) {
        controller.binding.sortBy.value = newValue!;
        controller.sortByAlphabet();
      },
      items: [
        DropdownMenuItem<String>(
          value: 'K_17'.tr,
          child: Text('K_17'.tr),
        ),
        DropdownMenuItem<String>(
          value: 'K_29'.tr,
          child: Text('K_29'.tr),
        ),
      ],
    );
  }
}
