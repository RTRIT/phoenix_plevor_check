import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:phoenix_plevor_check/domain/equipment_repository.dart';
import 'package:phoenix_plevor_check/model/equipment/complete/form_value.dart';
import 'package:phoenix_plevor_check/ui/component/component_button.dart';
import 'package:phoenix_plevor_check/utils/dialog/dialog_widget.dart';
import 'package:phoenix_plevor_check/utils/file_picker/file_utils.dart';
import 'package:phoenix_plevor_check/utils/loading/loading_utils.dart';

import 'image_selection_editing.dart';

class PhotoDialog extends StatelessWidget {
  final String title;
  final List<FormValue> values;
  final List<String> selectedIds;
  final PhotoDialogController controller;

  const PhotoDialog({
    super.key,
    required this.title,
    required this.values,
    required this.selectedIds,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return GetBuilder<PhotoDialogController>(
      assignId: true,
      init: controller,
      builder: (controller) {
        return DialogWidget(
          title: title,
          onBack: () {
            Get.back(result: controller.values);
          },
          children: [
            SizedBox(height: 24.h),
            Obx(() {
              return Expanded(
                child: ReorderableListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 40),
                    itemBuilder: (ctx, index) {
                      var item = controller.values[index];
                      if (item.isEmptyValue()) {
                        return SizedBox(
                          key: Key('$index'),
                        );
                      }
                      return ReorderableDragStartListener(
                        key: Key('$index'),
                        index: index,
                        child: Padding(
                          padding: EdgeInsets.only(bottom: 12.h),
                          child: ListTile(
                            tileColor: Get.theme.colorScheme.secondaryContainer,
                            title: Row(
                              children: [
                                ImageSelectionEditing(
                                  photo: item,
                                  onRemove: (value) {
                                    controller.removePhoto(value);
                                  },
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    item.name ?? '',
                                    overflow: TextOverflow.ellipsis,
                                    maxLines: 3,
                                    style: Get.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.bold),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                    itemCount: controller.values.length,
                    onReorder: (oldIndex, newIndex) {
                      if (oldIndex < newIndex) {
                        newIndex -= 1;
                      }
                      final item = controller.values.removeAt(oldIndex);
                      controller.values.insert(newIndex, item);
                      controller.values.refresh();
                    }),
              );
            }),
            ComponentButton(
              text: 'K_71'.tr,
              isFullWidth: true,
              onTap: () {
                controller.pickAndUploadImage();
              },
            ),
            Gap(32.h),
          ],
        );
      },
    );
  }
}

class PhotoDialogController extends GetxController {
  final List<String> selectedIds;
  final RxList<FormValue> formValues;
  final String equipmentId;

  PhotoDialogController(this.selectedIds, this.formValues, this.equipmentId);

  final EquipmentRepository repository = Get.find();

  RxList<FormValue> values = <FormValue>[].obs;

  @override
  onInit() {
    super.onInit();
    values.addAll(formValues);
  }

  Future<void> pickAndUploadImage() async {
    final pickedFile = await FilePickerUtils.pickImage();
    if (pickedFile != null) {
      var file = File(pickedFile.files.single.path!);
      //crop image
      var cropImage = await ImageCropper().cropImage(sourcePath: file.path);
      //upload image
      LoadingUtils.showLoading();
      try {
        await repository.uploadPhoto(filePath: cropImage!.path, equipmentId: equipmentId);
        var res = await repository.loadPhotos(equipmentId: equipmentId);
        values.clear();
        values.addAll(res);
        LoadingUtils.hideLoading();
      } catch (e) {
        LoadingUtils.hideLoading();
        LoadingUtils.showError(e);
      }
    }
  }

  void removePhoto(FormValue value) async {
    LoadingUtils.showLoading();
    try {
      await repository.deletePhoto(photoID: value.id ?? '');
      values.remove(value);
      LoadingUtils.hideLoading();
    } catch (e) {
      LoadingUtils.hideLoading();
      LoadingUtils.showError(e);
    }
  }
}
