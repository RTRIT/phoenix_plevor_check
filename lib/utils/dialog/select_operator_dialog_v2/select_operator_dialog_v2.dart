//Search Operator Dialog

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:phoenix_plevor_check/domain/equipment_repository.dart';
import 'package:phoenix_plevor_check/model/equipment/person_model.dart';
import 'package:phoenix_plevor_check/model/equipment/position_model.dart';
import 'package:phoenix_plevor_check/ui/component/component_input.dart';
import 'package:phoenix_plevor_check/utils/loading/loading_utils.dart';

class SelectOperatorDialogV2 extends StatelessWidget {
  const SelectOperatorDialogV2({super.key, required this.onSelected});

  final Function(String operatorId,String operatorType) onSelected;

  @override
  Widget build(BuildContext context) {
    return GetBuilder<SelectOperatorDialogController>(
      init: SelectOperatorDialogController(Get.find<EquipmentRepository>(), onSelected: onSelected),
      assignId: true,
      builder: (controller) {
        return Dialog(
          //full width
          insetPadding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Gap(8.h),
              Padding(
                padding: EdgeInsets.only(left: 8.w, right: 8.w),
                child: Row(
                  children: [
                    Text(
                      'K_57'.tr,
                      style: Get.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                    ),
                    const Spacer(),
                    CircleAvatar(
                      backgroundColor: Get.theme.colorScheme.secondaryContainer,
                      child: IconButton(
                        onPressed: () {
                          Get.back();
                        },
                        icon: const Icon(Icons.close),
                      ),
                    ),
                  ],
                ),
              ),
              Gap(8.h),
              Padding(
                padding: EdgeInsets.only(left: 8.w, right: 8.w),
                child: ComponentInput(
                  controller: controller.searchOperatorController,
                  leading: IconButton(
                    onPressed: () {
                      controller.searchOperator();
                    },
                    icon: const Icon(Icons.search),
                  ),
                  onSubmit: (value) {
                    controller.searchOperator();
                  },
                  trailing: IconButton(
                    onPressed: () {
                      controller.searchOperatorController.clear();
                    },
                    icon: const Icon(Icons.close),
                  ),
                  textInputAction: TextInputAction.search,
                ),
              ),
              Gap(8.h),
              // choosing options (search by person name or position) checkbox
              Row(
                children: [
                  Obx(() {
                    return Checkbox(
                      value: controller.isSearchByPersonName.value,
                      onChanged: (value) {
                        controller.isSearchByPersonName.value = value ?? false;
                        if (value == true) {
                          controller.isSearchByPosition.value = false;
                        }
                      },
                    );
                  }),
                  Text('K_66'.tr),
                ],
              ),
              Gap(4.h),
              Row(
                children: [
                  Obx(() {
                    return Checkbox(
                      value: controller.isSearchByPosition.value,
                      onChanged: (value) {
                        controller.isSearchByPosition.value = value ?? false;
                        if (value == true) {
                          controller.isSearchByPersonName.value = false;
                        }
                      },
                    );
                  }),
                  Text('K_67'.tr),
                ],
              ),
              Gap(8.h),
              Obx(() {
                if (controller.isSearchByPersonName.value) {
                  return Flexible(
                    child: Scrollbar(
                      child: Container(
                        color: Get.theme.colorScheme.primaryContainer,
                        child: ListView.separated(
                            padding: EdgeInsets.zero,
                            itemCount: controller.filterHR.length,
                            itemBuilder: (ctx, index) {
                              var hr = controller.filterHR[index];
                              return ListTile(
                                visualDensity: const VisualDensity(horizontal: 0, vertical: -2),
                                title: Text(hr.getFullName()),
                                onTap: () {
                                  controller.selectOperator(person: hr);
                                },
                              );
                            },
                            separatorBuilder: (ctx, index) {
                              return const Divider();
                            }),
                      ),
                    ),
                  );
                }
                if (controller.isSearchByPosition.value) {
                  return Flexible(
                    child: Scrollbar(
                      child: Container(
                        color: Get.theme.colorScheme.primaryContainer,
                        child: ListView.separated(
                            padding: EdgeInsets.zero,
                            itemCount: controller.filterPosition.length,
                            itemBuilder: (ctx, index) {
                              var position = controller.filterPosition[index];
                              return ListTile(
                                title: Padding(
                                  padding: EdgeInsets.only(left: position.getLeftPadding()),
                                  child: Text(position.getDisplayName()),
                                ),
                                onTap: () {
                                  controller.selectOperator(position: position);
                                },
                              );
                            },
                            separatorBuilder: (ctx, index) {
                              return const Divider();
                            }),
                      ),
                    ),
                  );
                }
                return SizedBox(
                  height: Get.height * 0.5,
                );
              }),
            ],
          ),
        );
      },
    );
  }
}

class SelectOperatorDialogController extends GetxController {
  final EquipmentRepository _repository;
  final Function(String operatorId,String operatorType) onSelected;
  SelectOperatorDialogController(this._repository, {required this.onSelected});

  final TextEditingController searchOperatorController = TextEditingController();
  RxBool isSearchByPersonName = true.obs;
  RxBool isSearchByPosition = false.obs;
  List<PersonModel> hrAll = <PersonModel>[].obs;
  RxList<PersonModel> filterHR = <PersonModel>[].obs;

  List<PositionModel> positionTree = <PositionModel>[].obs;
  RxList<PositionModel> filterPosition = <PositionModel>[].obs;

  String operatorId = '';
  String operatorType = ''; // 0: person, 1: position

  @override
  void onInit() {
    super.onInit();
    initData();
  }

  void initData() async {
    LoadingUtils.showLoading();
    try {
      hrAll = await _repository.getHRAll();
      filterHR.value = hrAll;
      positionTree = await _repository.getPositionTree();
      filterPosition.value = positionTree;
      LoadingUtils.hideLoading();
    } catch (e) {
      LoadingUtils.hideLoading();
      LoadingUtils.showError(e);
    }
  }

  void searchOperator() {
    var keyword = searchOperatorController.text;
    if (keyword.isEmpty) {
      return;
    }
    // reduce hr all by keyword
    filterHR.value =
        hrAll.where((element) => element.getFullName().toLowerCase().contains(keyword.toLowerCase())).toList();
    // reduce position tree by keyword
    filterPosition.value =
        positionTree.where((element) => element.title?.toLowerCase().contains(keyword.toLowerCase()) ?? false).toList();
  }

  void selectOperator({PersonModel? person, PositionModel? position}) {
    if (person != null) {
      operatorId = person.id ?? '';
      operatorType = '0';
    }
    if (position != null) {
      operatorId = position.id ?? '';
      operatorType = '1';
    }

    onSelected(operatorId, operatorType);
  }
}
