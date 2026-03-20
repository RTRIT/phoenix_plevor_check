import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:phoenix_plevor_check/domain/equipment_repository.dart';
import 'package:phoenix_plevor_check/model/equipment/complete/form_model.dart';
import 'package:phoenix_plevor_check/model/equipment/complete/form_value.dart';
import 'package:phoenix_plevor_check/ui/screen/add_new_equipment/editing_data_equipment/widget/photo_dialog.dart';
import 'package:phoenix_plevor_check/ui/screen/add_new_equipment/editing_data_equipment/widget/select_linked_equipment_dialog.dart';
import 'package:phoenix_plevor_check/ui/screen/add_new_equipment/editing_data_equipment/widget/select_linkedio_dialog.dart';
import 'package:phoenix_plevor_check/ui/screen/home/home_controller.dart';
import 'package:phoenix_plevor_check/utils/loading/loading_utils.dart';
import 'package:phoenix_plevor_check/utils/routes/app_navigators.dart';

import 'editing_data_equipment_binding.dart';

class EditingDataEquipmentController extends GetxController {
  final EditingDataEquipmentBinding binding = EditingDataEquipmentBinding();

  final EquipmentRepository equipmentRepository =
      Get.find<EquipmentRepository>();

  @override
  void onInit() {
    super.onInit();
    initData();
  }

  void initData() {
    binding.equipmentId = Get.arguments['equipmentId'];
    binding.forms.value = Get.arguments['forms'];
    binding.isFromDetail = Get.arguments['isFromDetail'] ?? false;
    addTextEditingControllers();
    mapDataToForms();
  }

  Future<void> loadDocuments() async {
    LoadingUtils.showLoading();
    try {
      var documents = await equipmentRepository.getDocuments(
          equipmentId: binding.equipmentId);
      binding.documents.value = documents;
      LoadingUtils.hideLoading();
    } catch (e) {
      LoadingUtils.hideLoading();
      LoadingUtils.showError(e, duration: const Duration(seconds: 6));
    }
  }

  void addTextEditingControllers() {
    binding.forms
        .where((element) => element.formType?.isTextEditing() == true)
        .forEach((element) {
      element.controller = TextEditingController();
    });
  }

  void saveTextsTemporary() {
    for (var element in binding.forms) {
      if (element.formType?.isTextEditing() == true) {
        element.selectedResponse?.first = element.controller?.text ?? '';
      }
    }
  }

  void mapDataToForms() {
    for (var element in binding.forms) {
      if (element.formType?.isTextEditing() == true) {
        element.controller?.text = element.selectedResponse?.first ?? '';
      }
    }

    List<String> allSelectedIds = [];
    List<FormValue> allSelectedValues = [];
    binding.forms
        .where((element) => element.formType == FormType.photo)
        .forEach((element) {
      if (element.value?.firstOrNull?.isEmptyValue() == true) {
        return;
      }
      allSelectedIds.addAll(element.selectedResponse ?? []);
      allSelectedValues.addAll(element.value ?? []);
    });
    photoDialogController = PhotoDialogController(
      allSelectedIds,
      allSelectedValues.obs,
      binding.equipmentId,
    );

    var linkedIO = binding.forms
        .firstWhereOrNull((element) => element.name == 'linked_io');
    var linkedIOres = linkedIO?.selectedResponse;
    List<FormValue> linkedIOSelected = [];
    linkedIOres?.forEach((element) {
      var found = linkedIO?.value?.firstWhereOrNull((e) => e.id == element);
      if (found != null) {
        linkedIOSelected.add(found);
      }
    });
    selectLinkedIOController = SelectLinkedIOController(linkedIOSelected);

    var linkedEquipment = binding.forms
        .firstWhereOrNull((element) => element.name == 'linkedequipment');
    var linkedEquipmentRes = linkedEquipment?.selectedResponse;
    List<FormValue> linkedEquipmentSelected = [];
    linkedEquipmentRes?.forEach((element) {
      var found =
          linkedEquipment?.value?.firstWhereOrNull((e) => e.id == element);
      if (found != null) {
        linkedEquipmentSelected.add(found);
      }
    });
    selectLinkedEquipmentController =
        SelectLinkedEquipmentController(linkedEquipmentSelected);

    binding.photoValue.value = binding.forms
        .firstWhereOrNull((element) => element.formType == FormType.photo);
  }

  @override
  void onClose() {
    super.onClose();
    binding.forms
        .where((element) => element.formType?.isTextEditing() == true)
        .forEach((element) {
      element.controller?.dispose();
    });
  }

  late PhotoDialogController photoDialogController;

  void saveData() async {
    LoadingUtils.showLoading();
    try {
      await equipmentRepository.saveEquipment(
        forms: binding.forms,
        equipmentId: binding.equipmentId,
      );
      LoadingUtils.hideLoading();
      Get.back();
      if (binding.isFromDetail) {
        Get.back(result: true);
      } else {
        AppNavigators.gotoEquipmentDetail(
            equipmentId: binding.equipmentId,
            onBack: () {
              Get.close(3);
              Get.find<HomeController>().getOverview(isRefresh: true);
            });
        LoadingUtils.showMessage('K_115'.tr);
      }
    } catch (e) {
      LoadingUtils.hideLoading();
      LoadingUtils.showError(e, duration: const Duration(seconds: 6));
    }
  }

  late SelectLinkedIOController selectLinkedIOController;
  late SelectLinkedEquipmentController selectLinkedEquipmentController;
}
