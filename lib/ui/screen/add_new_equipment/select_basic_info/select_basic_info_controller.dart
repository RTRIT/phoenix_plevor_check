import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:phoenix_plevor_check/domain/equipment_repository.dart';
import 'package:phoenix_plevor_check/utils/dialog/create_edit_dialog.dart';
import 'package:phoenix_plevor_check/utils/keyboard/keyboard_utils.dart';
import 'package:phoenix_plevor_check/utils/loading/loading_utils.dart';
import 'package:phoenix_plevor_check/utils/routes/app_navigators.dart';

import 'select_basic_info_binding.dart';

class SelectBasicInfoController extends GetxController {
  final SelectBasicInfoBinding binding = SelectBasicInfoBinding();

  final EquipmentRepository _equipmentRepository;

  SelectBasicInfoController(this._equipmentRepository);

  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  void onInit() {
    super.onInit();
    init();
  }

  void init() {
    binding.wizard.value = Get.arguments;
    binding.nameController.text = binding.wizard.value?.name ?? '';
    binding.codeController.text = binding.wizard.value?.code ?? '';
    if (binding.wizard.value?.photos != null &&
        binding.wizard.value!.photos!.isNotEmpty) {
      binding.selectedPhoto.value = binding.wizard.value?.photos?.first;
    }
  }

  void onEditFromBack() {
    //   map name and code to forms
    if (binding.forms.isNotEmpty) {
      for (var element in binding.forms) {
        if (element.name == 'name' &&
            element.controller?.text != null &&
            element.controller?.text != "") {
          binding.nameController.text = element.controller!.text;
        } else if (element.name == 'code' &&
            element.controller?.text != null &&
            element.controller?.text != "") {
          binding.codeController.text = element.controller!.text;
        }
      }
    }
  }

  void onSaveFromEdit() {
    if (binding.forms.isNotEmpty) {
      for (var element in binding.forms) {
        if (element.name == 'name') {
          element.selectedResponse?.first = binding.nameController.text;
        } else if (element.name == 'code') {
          element.selectedResponse?.first = binding.codeController.text;
        }
      }
    }
  }

  Future<void> onCreateNew() async {
    binding.id = await _equipmentRepository.saveWizard(
      categoryId: binding.wizard.value?.idCategory ?? '',
      photoId: binding.selectedPhoto.value?.id?.toString() ?? '',
      name: binding.nameController.text,
      code: binding.codeController.text,
    );
    binding.forms = await _equipmentRepository.getEquipmentForm(
        equipmentId: binding.id?.toString() ?? '');
  }

  void saveWizardInfo() async {
    if (formKey.currentState?.validate() == false) {
      return;
    }
    if (binding.forms.isNotEmpty) {
      Get.dialog(
        CreateEditDialog(
          onCreateNew: () async {
            Get.back();
            LoadingUtils.showLoading();
            try {
              await onCreateNew();
              KeyboardUtils.hideKeyboard();
              AppNavigators.gotoEditingDataEquipment(
                forms: binding.forms,
                equipmentId: binding.id?.toString() ?? '',
              )?.then((form) {
                binding.forms = form;
                onEditFromBack();
              });
              LoadingUtils.hideLoading();
            } catch (e) {
              LoadingUtils.hideLoading();
              LoadingUtils.showError(e, duration: 5.seconds);
            }
          },
          onEdit: () async {
            Get.back();
            LoadingUtils.showLoading();
            onSaveFromEdit();
            try {
              KeyboardUtils.hideKeyboard();
              AppNavigators.gotoEditingDataEquipment(
                forms: binding.forms,
                equipmentId: binding.id?.toString() ?? '',
              )?.then((form) {
                binding.forms = form;
                onEditFromBack();
              });
              LoadingUtils.hideLoading();
            } catch (e) {
              LoadingUtils.hideLoading();
              LoadingUtils.showError(e, duration: 5.seconds);
            }
          },
        ),
      );
    } else {
      try {
        LoadingUtils.showLoading();
        await onCreateNew();
        KeyboardUtils.hideKeyboard();
        AppNavigators.gotoEditingDataEquipment(
          forms: binding.forms,
          equipmentId: binding.id?.toString() ?? '',
        )?.then((form) {
          binding.forms = form;
          onEditFromBack();
        });
        LoadingUtils.hideLoading();
      } catch (e) {
        LoadingUtils.hideLoading();
        LoadingUtils.showError(e, duration: 5.seconds);
      }
    }
    return;
  }
}
