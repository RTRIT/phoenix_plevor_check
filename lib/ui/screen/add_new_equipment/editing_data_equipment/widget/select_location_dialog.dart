import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:phoenix_plevor_check/data/repository/equipment_repository_impl.dart';
import 'package:phoenix_plevor_check/domain/equipment_repository.dart';
import 'package:phoenix_plevor_check/model/equipment/cover_location_model.dart';
import 'package:phoenix_plevor_check/model/equipment/location_model.dart';
import 'package:phoenix_plevor_check/utils/dialog/dialog_widget.dart';
import 'package:phoenix_plevor_check/utils/loading/loading_utils.dart';

class SelectLocationDialog extends StatelessWidget {
  const SelectLocationDialog({super.key});

  @override
  Widget build(BuildContext context) {
    Get.lazyPut<EquipmentRepository>(() => EquipmentRepositoryImpl());
    return GetBuilder<SelectLocationController>(
      init: SelectLocationController(Get.find()),
      assignId: true,
      builder: (controller) {
        return Obx(() {
          return DialogWidget(
            title: 'K_52'.tr,
            children: controller.isLoading.value == true
                ? [
                    const Center(
                      child: CircularProgressIndicator(),
                    )
                  ]
                : [
                    const SizedBox(height: 12),
                    Obx(() {
                      if (controller.hasLocations.value) {
                        return InkWell(
                          onTap: () {
                            controller.hasLocations.value = false;
                          },
                          child: Container(
                            width: 32.w,
                            margin: EdgeInsets.only(left: 8.w, right: 8.w),
                            decoration: BoxDecoration(
                              color: Get.theme.colorScheme.secondaryContainer,
                              borderRadius: BorderRadius.circular(8.r),
                            ),
                            child: Icon(Icons.arrow_back_outlined,
                                color: Theme.of(context).primaryColorDark),
                          ),
                        );
                      }
                      return const SizedBox();
                    }),
                    const SizedBox(height: 12),
                    Obx(
                      () {
                        if (controller.coverLocations.isEmpty) {
                          return Center(
                            child: Text(
                              'K_117'.tr,
                              style: Get.textTheme.bodyLarge,
                            ),
                          );
                        }
                        return !controller.hasLocations.value
                            ? Flexible(
                                child: Container(
                                  color: Get.theme.colorScheme.primaryContainer,
                                  child: ListView.separated(
                                    shrinkWrap: true,
                                    padding: EdgeInsets.zero,
                                    itemCount: controller.coverLocations.length,
                                    itemBuilder: (ctx, index) {
                                      var coverLocation =
                                          controller.coverLocations[index];
                                      return ListTile(
                                        title: Text(coverLocation.name ?? ''),
                                        onTap: () {
                                          controller.coverLocationId =
                                              coverLocation.id ?? '';
                                          controller.getLocationsById();
                                        },
                                      );
                                    },
                                    separatorBuilder:
                                        (BuildContext context, int index) {
                                      return const Divider();
                                    },
                                  ),
                                ),
                              )
                            : Flexible(
                                child: Container(
                                  color: Get.theme.colorScheme.primaryContainer,
                                  child: ListView.separated(
                                    shrinkWrap: true,
                                    padding: EdgeInsets.zero,
                                    itemCount: controller.locations.length,
                                    itemBuilder: (ctx, index) {
                                      var location =
                                          controller.locations[index];
                                      return ListTile(
                                        title: Padding(
                                          padding: EdgeInsets.only(
                                              left: location.leftPadding),
                                          child: Text(location.title ?? ''),
                                        ),
                                        onTap: () {
                                          controller.locationId =
                                              location.id ?? '';
                                          Get.back(result: location);
                                        },
                                      );
                                    },
                                    separatorBuilder:
                                        (BuildContext context, int index) {
                                      return const Divider();
                                    },
                                  ),
                                ),
                              );
                      },
                    ),
                  ],
          );
        });
      },
    );
  }
}

class SelectLocationController extends GetxController {
  final EquipmentRepository _repository;

  SelectLocationController(this._repository);

  RxBool isLoading = true.obs;

  RxList<CoverLocation> coverLocations = RxList([]);
  RxList<LocationModel> locations = RxList([]);
  RxBool hasLocations = false.obs;

  String coverLocationId = '';
  String locationId = '';

  @override
  void onInit() {
    super.onInit();
    getCoverLocations();
  }

  Future<void> getCoverLocations() async {
    try {
      coverLocations.value = await _repository.loadLocations();
      isLoading.value = false;
    } catch (e) {
      isLoading.value = false;
      LoadingUtils.showError(e);
    }
  }

  void getLocationsById() {
    LoadingUtils.showLoading();
    _repository.loadLocationsById(locationId: coverLocationId).then((value) {
      LoadingUtils.hideLoading();
      locations.value = value;
      hasLocations.value = value.isNotEmpty;
    }).catchError((onError) {
      LoadingUtils.hideLoading();
      LoadingUtils.showError(onError);
    });
  }
}
