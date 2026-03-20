import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:phoenix_plevor_check/domain/equipment_repository.dart';
import 'package:phoenix_plevor_check/model/equipment/category_quipment_model.dart';
import 'package:phoenix_plevor_check/model/equipment/recently_used_category.dart';
import 'package:phoenix_plevor_check/ui/component/component_button.dart';
import 'package:phoenix_plevor_check/ui/component/component_input.dart';
import 'package:phoenix_plevor_check/utils/dialog/dialog_widget.dart';
import 'package:phoenix_plevor_check/utils/extension/string_extension.dart';
import 'package:phoenix_plevor_check/utils/loading/loading_utils.dart';

class SelectCategoryDialog extends StatelessWidget {
  final String title;
  final List<String>? selectedIds;

  const SelectCategoryDialog(
      {super.key, required this.title, this.selectedIds});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<SelectCategoryDialogController>(
      assignId: true,
      init: SelectCategoryDialogController(selectedIds),
      builder: (controller) {
        return Obx(() {
          return DialogWidget(
            title: title,
            children: (controller.isLoading.value)
                ? [const Center(child: CircularProgressIndicator())]
                : [
                    Gap(20.h),
                    ComponentInput(
                      leading: const Icon(Icons.search),
                      controller: controller.searchController,
                      textInputAction: TextInputAction.search,
                      onChanged: (value) {
                        controller.searchCategory();
                      },
                      trailing: IconButton(
                        onPressed: () {
                          controller.searchController.clear();
                        },
                        icon: const Icon(Icons.close),
                      ),
                    ),
                    Gap(20.h),
                    Container(
                      height: 50.h,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        color: Get.theme.primaryColor,
                      ),
                      child: Row(
                        children: [
                          // 2 tabs recently used and categories
                          Expanded(
                            child: TabBar(
                              controller: controller.tabController,
                              indicatorWeight: 3,
                              indicatorPadding:
                                  EdgeInsets.symmetric(horizontal: 8.w),
                              tabs: [
                                Tab(
                                  text: 'K_152'.hardCode(),
                                ),
                                Tab(
                                  text: 'K_118'.tr,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: TabBarView(
                        controller: controller.tabController,
                        children: [
                          // recently used
                          ListView.separated(
                            itemBuilder: (ctx, index) {
                              var item = controller.recentlyUsed[index];
                              return CheckboxListTile(
                                title: Text(item.title ?? ''),
                                value: controller.selectedRecentlyUsed
                                    .contains(item),
                                onChanged: (value) {
                                  if (value == true) {
                                    controller.selectedRecentlyUsed.add(item);
                                  } else {
                                    controller.selectedRecentlyUsed
                                        .remove(item);
                                  }
                                  controller.recentlyUsed.refresh();
                                },
                              );
                            },
                            separatorBuilder: (ctx, index) =>
                                const SizedBox(height: 12),
                            itemCount: controller.recentlyUsed.length,
                          ),
                          // categories
                          ListView.separated(
                            itemBuilder: (ctx, index) {
                              var item = controller.categories[index];
                              return CheckboxListTile(
                                title: Text(item.name ?? ''),
                                value: controller.selectedCategories
                                    .contains(item),
                                onChanged: (value) {
                                  if (value == true) {
                                    controller.selectedCategories.add(item);
                                  } else {
                                    controller.selectedCategories.remove(item);
                                  }
                                  controller.categories.refresh();
                                },
                              );
                            },
                            separatorBuilder: (ctx, index) =>
                                const SizedBox(height: 12),
                            itemCount: controller.categories.length,
                          ),
                        ],
                      ),
                    ),
                    Gap(20.h),
                    Obx(() {
                      if (controller.isLoading.value) {
                        return const SizedBox();
                      }
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 12),
                          ComponentButton(
                            text: 'K_65'.tr.toUpperCase(),
                            isFullWidth: true,
                            onTap: () {
                              List<String> names = controller.selectedCategories
                                  .map((e) => e.name ?? '')
                                  .toList();
                              for (var element
                                  in controller.selectedRecentlyUsed) {
                                if (!names.contains(element.title)) {
                                  names.add(element.title ?? '');
                                }
                              }
                              List<String> ids = controller.selectedCategories
                                  .map((e) => e.id ?? '')
                                  .toList();
                              for (var element
                                  in controller.selectedRecentlyUsed) {
                                if (!ids.contains(element.id)) {
                                  ids.add(element.id ?? '');
                                }
                              }

                              var result = {
                                'name': names.join(', '),
                                'id': ids,
                              };
                              Get.back(result: result);
                            },
                          ),
                        ],
                      );
                    }),
                  ],
          );
        });
      },
    );
  }
}

class SelectCategoryDialogController extends GetxController
    with GetSingleTickerProviderStateMixin {
  final EquipmentRepository _equipmentRepository = Get.find();

  late TabController tabController;
  final TextEditingController searchController = TextEditingController();

  final List<String>? selectedIds;

  SelectCategoryDialogController(this.selectedIds);

  RxList<CategoryEquipmentModel> categories = <CategoryEquipmentModel>[].obs;
  RxList<RecentlyUsedCategory> recentlyUsed = <RecentlyUsedCategory>[].obs;

  RxBool isLoading = true.obs;

  List<CategoryEquipmentModel> selectedCategories = [];
  List<RecentlyUsedCategory> selectedRecentlyUsed = [];

  List<CategoryEquipmentModel> allCategories = [];
  List<RecentlyUsedCategory> allRecentlyUsed = [];

  @override
  onInit() {
    super.onInit();
    getCategories();
    tabController = TabController(length: 2, vsync: this);
  }

  @override
  onClose() {
    searchController.dispose();
    tabController.dispose();
    super.onClose();
  }

  Future<void> getCategories() async {
    try {
      allCategories = await _equipmentRepository.loadCategoryEquipments();
      categories.value = allCategories;
      allRecentlyUsed = await _equipmentRepository.getRecentlyUsedCategory();
      recentlyUsed.value = allRecentlyUsed;
      findSelected();
      isLoading.value = false;
    } catch (e) {
      isLoading.value = false;
      LoadingUtils.showError(e);
    }
  }

  void findSelected() {
    if (selectedIds != null) {
      for (var id in selectedIds!) {
        var category =
            categories.firstWhereOrNull((element) => element.id == id);
        var recentlyUsedCategory =
            recentlyUsed.firstWhereOrNull((element) => element.id == id);
        if (category != null) {
          selectedCategories.add(category);
        }
        if (recentlyUsedCategory != null) {
          selectedRecentlyUsed.add(recentlyUsedCategory);
        }
      }
    }
  }

  void searchCategory() {
    var text = searchController.text;
    if (text.isEmpty) {
      categories.value = allCategories;
      recentlyUsed.value = allRecentlyUsed;
      return;
    }
    categories.value = categories
        .where((element) =>
            element.name?.toLowerCase().contains(text.toLowerCase()) == true)
        .toList();
    recentlyUsed.value = recentlyUsed
        .where((element) =>
            element.title?.toLowerCase().contains(text.toLowerCase()) == true)
        .toList();
  }
}
