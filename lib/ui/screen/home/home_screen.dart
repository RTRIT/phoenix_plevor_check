import 'package:flutter/material.dart';
import 'package:flutter_expandable_fab/flutter_expandable_fab.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:phoenix_plevor_check/ui/item/status_item.dart';
import 'package:phoenix_plevor_check/ui/screen/home/home_controller.dart';
import 'package:phoenix_plevor_check/ui/screen/home/widgets/expandable_fab.dart';
import 'package:phoenix_plevor_check/utils/app_variable.dart';
import 'package:phoenix_plevor_check/utils/enum/equipment_status.dart';
import 'package:phoenix_plevor_check/utils/extension/string_extension.dart';
import 'package:phoenix_plevor_check/utils/routes/app_navigators.dart';

class HomeScreen extends GetWidget<HomeController> {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final binding = controller.binding;
    return PopScope(
      canPop: false,
      child: Scaffold(
          appBar: AppBar(
            title: Text('K_1'.tr),
            actions: [
              IconButton(
                onPressed: () {
                  controller.getOverview(isRefresh: true);
                },
                icon: const Icon(Icons.refresh),
              ),
              PopupMenuButton(
                icon: const Icon(Icons.menu),
                itemBuilder: (BuildContext context) {
                  return [
                    PopupMenuItem(
                      value: 1,
                      child: Text('K_40'.tr),
                      onTap: () {
                        AppNavigators.gotoProperties();
                      },
                    ),
                    PopupMenuItem(
                      value: 2,
                      onTap: () {
                        controller.logout();
                      },
                      child: Text('K_41'.tr),
                    ),
                  ];
                },
              ),
            ],
          ),
          body: Obx(() {
            return Container(
              padding: EdgeInsets.all(24.w),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    StatusItem(
                      status: 'K_9'.tr,
                      count: binding.overview.value.overdue.avoidNull(),
                      color: EquipmentStatus.overdue.color,
                      countColor: Colors.white,
                      onTap: () {
                        _openEquipmentList(status: EquipmentStatus.overdue);
                      },
                    ),
                    Gap(16.w),
                    StatusItem(
                      status: 'K_10'.tr,
                      count: binding.overview.value.warning.avoidNull(),
                      color: Colors.orangeAccent,
                      onTap: () {
                        _openEquipmentList(status: EquipmentStatus.warning);
                      },
                    ),
                    Gap(16.w),
                    StatusItem(
                      status: 'K_11'.tr,
                      count: binding.overview.value.ok.avoidNull(),
                      color: EquipmentStatus.ok.color,
                      onTap: () {
                        _openEquipmentList(status: EquipmentStatus.ok);
                      },
                    ),
                  ],
                ),
              ),
            );
          }),
          floatingActionButtonLocation: ExpandableFab.location,
          floatingActionButton: CustomExpandableFab()),
    );
  }

  void _openEquipmentList({required EquipmentStatus status}) {
    AppNavigators.gotoEquipmentList(status: status)?.then((value) {
      //refresh data
      if (AppVariable.shouldRefreshHome) {
        controller.getOverview(isRefresh: true);
        AppVariable.shouldRefreshHome = false;
      }
    });
  }
}
