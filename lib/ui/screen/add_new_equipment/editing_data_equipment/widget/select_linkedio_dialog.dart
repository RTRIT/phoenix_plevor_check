import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:phoenix_plevor_check/domain/equipment_repository.dart';
import 'package:phoenix_plevor_check/model/equipment/complete/form_value.dart';
import 'package:phoenix_plevor_check/ui/component/component_button.dart';
import 'package:phoenix_plevor_check/utils/dialog/dialog_widget.dart';

class SelectLinkedIODialog extends StatelessWidget {
  final String title;
  final SelectLinkedIOController controller;

  const SelectLinkedIODialog({
    super.key,
    required this.title,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return GetBuilder<SelectLinkedIOController>(
      assignId: true,
      init: controller,
      builder: (controller) {
        return DialogWidget(
          title: title,
          children: [
            Obx(() {
              if (controller.isLoading.value) {
                return const Center(
                  child: CircularProgressIndicator(),
                );
              }
              return Flexible(
                child: ListView.builder(
                  padding: EdgeInsets.zero,
                  itemBuilder: (context, index) {
                    final item = controller.values[index];
                    return CheckboxListTile(
                      onChanged: (val) {
                        if (val != null && val) {
                          controller.selected.add(item);
                        } else {
                          controller.selected.remove(item);
                        }
                        controller.values.refresh();
                      },
                      title: Text(item.name ?? ''),
                      value: controller.selected.contains(item),
                    );
                  },
                  itemCount: controller.values.length,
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

class SelectLinkedIOController extends GetxController {
  final EquipmentRepository _equipmentRepository = Get.find();

  RxList<FormValue> values = <FormValue>[].obs;
  List<FormValue> selected;
  RxBool isLoading = true.obs;

  SelectLinkedIOController(this.selected);

  @override
  void onInit() {
    super.onInit();
    fetchValues();
  }

  void fetchValues() async {
    values.value = await _equipmentRepository.loadLinkedIO();
    isLoading.value = false;
  }
}
