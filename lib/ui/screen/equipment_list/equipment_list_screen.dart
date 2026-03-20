import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:liquid_pull_to_refresh/liquid_pull_to_refresh.dart';
import 'package:loadmore/loadmore.dart';
import 'package:phoenix_plevor_check/ui/component/component_divider.dart';
import 'package:phoenix_plevor_check/ui/component/component_input.dart';
import 'package:phoenix_plevor_check/ui/component/component_space.dart';
import 'package:phoenix_plevor_check/ui/item/equipment_list_item.dart';
import 'package:phoenix_plevor_check/ui/widget/loadmore_delegate_widget.dart';
import 'package:phoenix_plevor_check/utils/app_variable.dart';
import 'package:phoenix_plevor_check/utils/enum/equipment_status.dart';
import 'package:phoenix_plevor_check/utils/routes/app_navigators.dart';
import 'package:phoenix_plevor_check/utils/styles/app_styles.dart';

import 'equipment_list_controller.dart';

class EquipmentListScreen extends GetWidget<EquipmentListController> {
  const EquipmentListScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Obx(() {
          return Text(controller.binding.status.value.getName);
        }),
      ),
      body: Container(
        padding: EdgeInsets.all(16.w),
        child: Column(
          children: [
            // HIDE SEARCH BAR
            Visibility(
              visible: false,
              child: Row(
                children: [
                  Expanded(
                    child: ComponentInput(
                      label: 'K_12'.tr,
                      textInputAction: TextInputAction.search,
                    ),
                  ),
                  ComponentSpace(8.w),
                  Container(
                    decoration: BoxDecoration(
                      color: Theme.of(context).primaryColor,
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    child: IconButton(
                        onPressed: () {},
                        icon: const Icon(
                          Icons.search,
                          color: Colors.white,
                        )),
                  ),
                ],
              ),
            ),
            Gap(16.w),
            Container(
              width: Get.width,
              padding: EdgeInsets.symmetric(vertical: 8.sp, horizontal: 16.sp),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(2.r),
                color: Theme.of(context).primaryColor,
              ),
              child: Text(
                'K_13'.tr,
                style: AppStyles.getTextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            // ListView.Builder
            Gap(16.w),
            Expanded(
              child: Obx(() {
                return LiquidPullToRefresh(
                  animSpeedFactor: 2.5,
                  onRefresh: () async {
                    await controller.reset();
                  },
                  color: Theme.of(context).primaryColor,
                  showChildOpacityTransition: false,
                  child: LoadMore(
                    isFinish: !controller.binding.hasNextPage,
                    onLoadMore: controller.loadMore,
                    whenEmptyLoad: false,
                    delegate: const LoadMoreDelegateWidget(),
                    child: ListView.separated(
                      shrinkWrap: true,
                      itemBuilder: (c, i) {
                        var item = controller.binding.equipments[i];
                        return EquipmentListItem(
                          item: item,
                          status: controller.binding.status.value,
                          onTap: () {
                            AppNavigators.gotoEquipmentDetail(equipmentId: '${item.id}')?.then((value) {
                              if (AppVariable.shouldRefreshEquipmentList) {
                                controller.reset();
                                AppVariable.shouldRefreshEquipmentList = false;
                              }
                            });
                          },
                        );
                      },
                      separatorBuilder: (i, c) {
                        return const ComponentDivider(
                          thickness: 0.3,
                        );
                      },
                      itemCount: controller.binding.equipments.length,
                    ),
                  ),
                );
              }),
            )
          ],
        ),
      ),
    );
  }
}
