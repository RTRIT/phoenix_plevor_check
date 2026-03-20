// ignore_for_file: invalid_use_of_protected_member

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:phoenix_plevor_check/data_controller.dart';
import 'package:phoenix_plevor_check/ui/screen/equipment_detail/index/equip_detail_holder_screen.dart';

import 'equipment_detail_controller.dart';

class EquipmentDetailScreen extends GetWidget<EquipmentDetailController> {
  @override
  final String? tag;

  const EquipmentDetailScreen({Key? key, this.tag}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return DefaultTabController(
        length: 2,
        initialIndex: 0,
        child: Scaffold(
          appBar: AppBar(
            title: Text(controller.binding.model.value?.name ?? ''),
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_ios_new),
              onPressed: () {
                Get.back();
                controller.onBack?.call();
              },
            ),
            //menu action
            actions: <Widget>[
              if (Get.find<DataController>().user?.equipmentPermission?.u == true)
                PopupMenuButton<String>(
                  onSelected: (String choice) {
                    controller.onMenuActionsSelect(choice);
                  },
                  itemBuilder: (BuildContext context) {
                    return controller.menuActions.map((String choice) {
                      return PopupMenuItem<String>(
                        value: choice,
                        child: Text(choice),
                      );
                    }).toList();
                  },
                ),
            ],
          ),
          resizeToAvoidBottomInset: false,
          body: EquipmentDetailHolder(
            model: controller.binding.model.value,
            properties: controller.binding.properties.value,
            documents: controller.binding.documents.value,
            histories: controller.binding.histories.value,
          ),
        ),
      );
    });
  }
}
