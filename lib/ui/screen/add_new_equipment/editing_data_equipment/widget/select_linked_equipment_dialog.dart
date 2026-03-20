import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:phoenix_plevor_check/domain/equipment_repository.dart';
import 'package:phoenix_plevor_check/model/equipment/complete/form_value.dart';
import 'package:phoenix_plevor_check/ui/component/component_button.dart';
import 'package:phoenix_plevor_check/ui/component/component_input.dart';
import 'package:phoenix_plevor_check/utils/dialog/dialog_widget.dart';
import 'package:phoenix_plevor_check/utils/extension/string_extension.dart';
import 'package:phoenix_plevor_check/utils/loading/loading_utils.dart';

class SelectLinkedEquipmentDialog extends StatelessWidget {
  final String title;
  final SelectLinkedEquipmentController controller;

  const SelectLinkedEquipmentDialog({
    super.key,
    required this.title,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return GetBuilder<SelectLinkedEquipmentController>(
      assignId: true,
      init: controller,
      builder: (controller) {
        return DialogWidget(
          title: title,
          children: [
            Gap(20.h),
            //Search input
            Obx(() {
              if (controller.isLoading.value) {
                return const SizedBox.shrink();
              }
              return Row(
                children: [
                  Expanded(
                    child: ComponentInput(
                      leading: const Icon(Icons.search),
                      controller: controller.searchController,
                      textInputAction: TextInputAction.search,
                      onChanged: (value) {
                        // controller.searchEquipment();
                      },
                      trailing: IconButton(
                        onPressed: () {
                          controller.searchController.clear();
                        },
                        icon: const Icon(Icons.close),
                      ),
                    ),
                  ),
                  Gap(16.w),
                  CircleAvatar(
                    backgroundColor: Colors.grey[200],
                    child: IconButton(
                      onPressed: () {
                        controller.searchEquipmentAPI();
                      },
                      icon: const Icon(Icons.search),
                    ),
                  ),
                ],
              );
            }),
            Obx(() {
              if (controller.isLoading.value) {
                return const Center(
                  child: CircularProgressIndicator(),
                );
              }
              if (controller.displayValues.isEmpty && controller.isSearching.isFalse) {
                return Expanded(
                  child: Center(
                    child: Text('K_147'.hardCode()),
                  ),
                );
              }
              return Flexible(
                fit: FlexFit.loose,
                child: ListView.builder(
                  padding: EdgeInsets.zero,
                  itemBuilder: (context, index) {
                    final item = controller.displayValues[index];
                    return CheckboxListTile(
                      onChanged: (val) {
                        if (val != null && val) {
                          controller.selected.add(item);
                        } else {
                          controller.selected.remove(item);
                        }
                        controller.displayValues.refresh();
                      },
                      title: Text(item.name ?? ''),
                      value: controller.selected.contains(item),
                    );
                  },
                  itemCount: controller.displayValues.length,
                ),
              );
            }),
            Obx(() {
              if (controller.isLoading.value) {
                return const SizedBox.shrink();
              }
              return ComponentButton(
                isFullWidth: true,
                text: 'K_65'.tr.toUpperCase(),
                onTap: () {
                  Get.back(result: controller.selected);
                },
              );
            }),
          ],
        );
      },
    );
  }
}

class SelectLinkedEquipmentController extends GetxController {
  final EquipmentRepository _equipmentRepository = Get.find();

  List<FormValue> values = <FormValue>[].obs;
  RxList<FormValue> displayValues = <FormValue>[].obs;

  List<FormValue> selected;

  SelectLinkedEquipmentController(this.selected);

  RxBool isLoading = true.obs;

  RxBool isSearching = false.obs;

  final searchController = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    fetchValues();
  }

  void fetchValues() async {
    values = await _equipmentRepository.loadLinkedEquipment();
    displayValues.addAll(values);
    isLoading.value = false;
  }

  void searchEquipment() {
    displayValues.clear();

    // If the search text is empty, display all items
    if (searchController.text.isEmpty) {
      displayValues.addAll(values);
      return;
    }

    // Perform case-insensitive search
    String searchText = searchController.text.toLowerCase();

    // Filter items based on the search text
    List<FormValue> foundItems =
        values.where((element) => element.name?.toLowerCase().contains(searchText) == true).toList();

    // Add the found items to the display list
    displayValues.addAll(foundItems);

    // Refresh the display list
    displayValues.refresh();
  }

  void searchEquipmentAPI() async {
    isSearching.value = true;
    LoadingUtils.showLoading();
    if (searchController.text.isEmpty) {
      displayValues.value = values;
      LoadingUtils.hideLoading();
      return;
    }
    try {
      displayValues.clear();
      var foundEquipments = await _equipmentRepository.searchLinkedEquipments(keyword: searchController.text);
      displayValues.addAll(foundEquipments);
      LoadingUtils.hideLoading();
      isSearching.value = false;
    } catch (e) {
      LoadingUtils.hideLoading();
      LoadingUtils.showError(e);
      isSearching.value = false;
    }
  }
}
