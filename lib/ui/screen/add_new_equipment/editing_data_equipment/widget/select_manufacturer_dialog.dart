import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:phoenix_plevor_check/domain/equipment_repository.dart';
import 'package:phoenix_plevor_check/model/equipment/manufacture_model.dart';
import 'package:phoenix_plevor_check/ui/component/component_button.dart';
import 'package:phoenix_plevor_check/utils/dialog/dialog_widget.dart';

class SelectManufacturerDialog extends StatelessWidget {
  final String title;
  final List<String> selectedIds;

  const SelectManufacturerDialog({
    super.key,
    required this.title,
    required this.selectedIds,
  });

  @override
  Widget build(BuildContext context) {
    return GetBuilder<SelectManufacturerController>(
      init: SelectManufacturerController(Get.find<EquipmentRepository>(), selectedIds),
      builder: (controller) {
        return Obx(() {
          return DialogWidget(
            title: title,
            children: [
              if (controller.isLoading.value)
                const Center(
                  child: CircularProgressIndicator(),
                )
              else
                Flexible(
                  child: ListView.builder(
                    shrinkWrap: true,
                    itemCount: controller.manufacturer.length,
                    itemBuilder: (context, index) {
                      final item = controller.manufacturer[index];
                      return CheckboxListTile(
                        onChanged: (val) {
                          if (val ?? false) {
                            controller.selected.add(item);
                          } else {
                            controller.selected.remove(item);
                          }
                          controller.manufacturer.refresh();
                        },
                        title: Text(item.name ?? ''),
                        value: controller.selected.contains(item),
                      );
                    },
                  ),
                ),
              const SizedBox(height: 12),
              if (!controller.isLoading.value)
                ComponentButton(
                  text: 'OK',
                  isFullWidth: true,
                  onTap: () {
                    Get.back(result: controller.selected);
                  },
                )
            ],
          );
        });
      },
    );
  }
}

class SelectManufacturerController extends GetxController {
  final EquipmentRepository _equipmentRepository;
  final List<String> selectedIds;

  SelectManufacturerController(this._equipmentRepository, this.selectedIds);

  RxList<ManufacturerModel> manufacturer = <ManufacturerModel>[].obs;
  RxBool isLoading = true.obs;
  RxList<ManufacturerModel> selected = <ManufacturerModel>[].obs;

  Future<void> getManufacturer() async {
    try {
      manufacturer.value = await _equipmentRepository.getManufacturer();
      for (var id in selectedIds) {
        final item = manufacturer.firstWhere((element) => element.id == id);
        selected.add(item);
      }
      isLoading.value = false;
    } catch (e) {
      isLoading.value = false;
    }
  }

  @override
  void onInit() {
    super.onInit();
    getManufacturer();
  }
}
