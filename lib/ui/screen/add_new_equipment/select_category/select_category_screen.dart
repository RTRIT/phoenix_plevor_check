import 'package:drop_down_search_field/drop_down_search_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:phoenix_plevor_check/model/equipment/category_quipment_model.dart';
import 'package:phoenix_plevor_check/ui/component/component_button.dart';

import 'select_category_controller.dart';

class SelectCategoryScreen extends GetWidget<SelectCategoryController> {
  const SelectCategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('K_119'.tr),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Gap(24.h),
            Text('K_119'.tr, style: Get.textTheme.titleLarge),
            Gap(12.h),
            DropDownSearchField<CategoryEquipmentModel>(
              isMultiSelectDropdown: false,
              textFieldConfiguration: TextFieldConfiguration(
                style: DefaultTextStyle.of(context).style,
                controller: controller.searchFieldController,
                decoration: InputDecoration(
                  border: const OutlineInputBorder(),
                  hintText: 'K_119'.tr,
                ),
              ),
              suggestionsCallback: (pattern) async {
                return await controller.searchByName(pattern);
              },
              itemBuilder: (context, suggestion) {
                return ListTile(
                  title: Text(suggestion.name ?? ''),
                );
              },
              onSuggestionSelected: (suggestion) {
                controller.binding.selectedCategory = suggestion;
                controller.searchFieldController.text = suggestion.name ?? '';
                Get.forceAppUpdate();
              },
              displayAllSuggestionWhenTap: true,
            ),
            Gap(12.h),
            Align(
              alignment: Alignment.centerRight,
              child: ComponentButton(
                text: 'K_65'.tr.toUpperCase(),
                onTap: () {
                  controller.getWizardInfo();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
