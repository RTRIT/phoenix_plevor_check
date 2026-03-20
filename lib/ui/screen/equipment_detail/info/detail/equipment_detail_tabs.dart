import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:phoenix_plevor_check/model/equipment/equipment_detail_model.dart';
import 'package:phoenix_plevor_check/ui/screen/equipment_detail/info/detail/equipment_detail_widget.dart';
import 'package:phoenix_plevor_check/ui/screen/equipment_detail/info/detail/equipment_jobs_widget.dart';

class EquipmentDetailtabs extends StatelessWidget {
  const EquipmentDetailtabs({super.key, this.model});

  final EquipmentDetailModel? model;

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      initialIndex: 0,
      child: Column(
        children: [
          TabBar(
            //background color
            unselectedLabelColor: Theme.of(context).colorScheme.tertiary,
            labelColor: Theme.of(context).colorScheme.tertiary,
            indicatorColor: Theme.of(context).colorScheme.outlineVariant,
            indicatorWeight: 2,
            tabs: [
              Tab(text: 'K_16'.tr),
              Tab(text: 'K_44'.tr),
            ],
          ),
          Expanded(
            child: TabBarView(
              children: [
                EquipmentDetailInfoWidget(model: model),
                EquipmentJobsWidget(model: model),
              ],
            ),
          )
        ],
      ),
    );
  }
}
