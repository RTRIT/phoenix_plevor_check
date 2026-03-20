import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:phoenix_plevor_check/model/equipment/complete/form_model.dart';
import 'package:phoenix_plevor_check/model/equipment/complete/form_value.dart';
import 'package:phoenix_plevor_check/model/equipment/location_model.dart';
import 'package:phoenix_plevor_check/model/equipment/manufacture_model.dart';
import 'package:phoenix_plevor_check/ui/component/component_input.dart';
import 'package:phoenix_plevor_check/ui/screen/add_new_equipment/editing_data_equipment/editing_data_equipment_controller.dart';
import 'package:phoenix_plevor_check/ui/screen/add_new_equipment/editing_data_equipment/widget/label_vertical.dart';
import 'package:phoenix_plevor_check/ui/screen/add_new_equipment/editing_data_equipment/widget/multiple_choice_dialog.dart';
import 'package:phoenix_plevor_check/ui/screen/add_new_equipment/editing_data_equipment/widget/select_category_dialog.dart';
import 'package:phoenix_plevor_check/ui/screen/add_new_equipment/editing_data_equipment/widget/select_linked_equipment_dialog.dart';
import 'package:phoenix_plevor_check/ui/screen/add_new_equipment/editing_data_equipment/widget/select_location_dialog.dart';
import 'package:phoenix_plevor_check/ui/screen/add_new_equipment/editing_data_equipment/widget/select_manufacturer_dialog.dart';
import 'package:phoenix_plevor_check/ui/screen/add_new_equipment/editing_data_equipment/widget/single_choice_dialog.dart';
import 'package:phoenix_plevor_check/utils/extension/datetime_extension.dart';
import 'package:phoenix_plevor_check/utils/keyboard/keyboard_utils.dart';

class FormEditItemWidget extends GetWidget<EditingDataEquipmentController> {
  final FormModel item;

  const FormEditItemWidget({
    super.key,
    required this.item,
  });

  @override
  Widget build(BuildContext context) {
    switch (item.formType) {
      case null:
        return Text(
          item.name ?? '',
          style: Get.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.bold),
        );
      case FormType.text:
        // return Text('TEXT NE ${item.type}');
        return LabelVertical(
          label: item.title ?? '',
          isRequired: item.required ?? false,
          children: [
            ComponentInput(
              keyboardType: TextInputType.multiline,
              label: item.title ?? '',
              controller: item.controller,
            ),
          ],
        );
      case FormType.single:
        if (item.name == 'location') {
          return InkWell(
            onTap: () async {
              LocationModel? res = await Get.dialog(
                const SelectLocationDialog(),
              );
              if (res != null) {
                item.selectedResponse = [res.id ?? ''];
                item.displayValue = res.title ?? '';
                Get.forceAppUpdate();
                KeyboardUtils.hideKeyboard();
              }
            },
            child: LabelVertical(
              label: item.title ?? '',
              isRequired: item.required ?? false,
              selectedValue: item.displayValue,
            ),
          );
        }
        if (item.name == 'caretaker') {
          return const SizedBox();
        }
        return InkWell(
          onTap: () async {
            final FormValue? result = await Get.dialog(
              SingleChoiceDialog(
                title: item.title ?? '',
                values: item.value ?? [],
                selectedId: item.selectedResponse?.firstOrNull,
              ),
            );
            if (result != null) {
              item.selectedResponse = [result.id ?? ''];
              Get.forceAppUpdate();
              KeyboardUtils.hideKeyboard();
            }
          },
          child: LabelVertical(
            label: item.title ?? '',
            isRequired: item.required ?? false,
            selectedValue: item.displayValue,
          ),
        );
      case FormType.multiple:
        if (item.name == 'manufacturer' || item.name == 'importerseller') {
          return InkWell(
              onTap: () async {
                RxList<ManufacturerModel>? res = await Get.dialog(
                  SelectManufacturerDialog(
                    title: item.title ?? '',
                    selectedIds: item.selectedResponse ?? [],
                  ),
                );
                if (res != null && res.isNotEmpty) {
                  item.selectedResponse = res.map((e) => e.id ?? '').toList();
                  item.value = res
                      .map((e) => FormValue(id: e.id, name: e.name, value: ""))
                      .toList();
                  item.displayValue = res.map((e) => e.name ?? '').join(', ');
                  Get.forceAppUpdate();
                  KeyboardUtils.hideKeyboard();
                }
              },
              child: LabelVertical(
                label: item.title ?? '',
                isRequired: item.required ?? false,
                selectedValue: item.displayValue,
              ));
        }
        if (item.name == 'category') {
          return InkWell(
            onTap: () async {
              Map<String, dynamic>? res = await Get.dialog(
                SelectCategoryDialog(
                  title: item.title ?? '',
                  selectedIds: item.selectedResponse,
                ),
              );
              if (res != null) {
                item.selectedResponse = res['id'];
                item.displayValue = res['name'];
                Get.forceAppUpdate();
                KeyboardUtils.hideKeyboard();
              }
            },
            child: LabelVertical(
              label: item.title ?? '',
              isRequired: item.required ?? false,
              selectedValue: item.displayValue,
            ),
          );
        }
        if (item.name == 'linkedio') {
          return const SizedBox();
        }
        if (item.name == 'linkedequipment') {
          return InkWell(
            onTap: () async {
              final List<FormValue>? result = await Get.dialog(
                SelectLinkedEquipmentDialog(
                  title: item.title ?? '',
                  controller: controller.selectLinkedEquipmentController,
                ),
              );
              if (result != null) {
                item.selectedResponse = result.map((e) => e.id ?? '').toList();
                item.displayValue = result.map((e) => e.name ?? '').join(', ');
                Get.forceAppUpdate();
                KeyboardUtils.hideKeyboard();
              }
            },
            child: LabelVertical(
              label: item.title ?? '',
              isRequired: item.required ?? false,
              selectedValue: item.displayValue,
            ),
          );
        }
        return InkWell(
          onTap: () async {
            final List<FormValue>? result = await Get.dialog(
              MultipleChoiceDialog(
                title: item.title ?? '',
                values: item.value ?? [],
                selectedIds: item.selectedResponse,
              ),
            );
            if (result != null) {
              item.selectedResponse = result.map((e) => e.id ?? '').toList();
              Get.forceAppUpdate();
              KeyboardUtils.hideKeyboard();
            }
          },
          child: LabelVertical(
            label: item.title ?? '',
            isRequired: item.required ?? false,
            selectedValue: item.displayValue,
          ),
        );
      case FormType.comment:
        return LabelVertical(
          label: item.name ?? '',
          isRequired: item.required ?? false,
          children: [
            ComponentInput(
              keyboardType: TextInputType.multiline,
              label: item.name ?? '',
              controller: item.controller,
            ),
          ],
        );
      case FormType.photo:
        return const SizedBox();
      case FormType.largetext:
        return LabelVertical(
          label: item.title ?? '',
          isRequired: item.required ?? false,
          children: [
            ComponentInput(
              maxLines: 3,
              keyboardType: TextInputType.multiline,
              label: item.title ?? '',
              controller: item.controller,
            ),
          ],
        );
      case FormType.calendar:
        return InkWell(
          onTap: () async {
            final result = await showDatePicker(
              context: context,
              initialDate: DateTime.now(),
              firstDate: DateTime(-0001),
              lastDate: DateTime(2100),
            );
            if (result != null) {
              item.selectedResponse = [result.toFormatString()];
              Get.forceAppUpdate();
              KeyboardUtils.hideKeyboard();
            }
          },
          child: LabelVertical(
            label: item.title ?? '',
            isRequired: item.required ?? false,
            children: [
              if (item.selectedResponse?.first != null)
                Text(
                  item.selectedResponse?.first ?? '',
                  style: Get.textTheme.bodyLarge
                      ?.copyWith(fontWeight: FontWeight.bold),
                ),
            ],
          ),
        );
      default:
        return Text(
          item.title ?? '',
          style: Get.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.bold),
        );
    }
  }
}
