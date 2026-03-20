import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:phoenix_plevor_check/domain/equipment_repository.dart';
import 'package:phoenix_plevor_check/model/equipment/complete/complete_job_form_model.dart';
import 'package:phoenix_plevor_check/model/equipment/complete/form_model.dart';
import 'package:phoenix_plevor_check/model/equipment/job_action_model.dart';
import 'package:phoenix_plevor_check/ui/screen/equipment_detail/index/equipment_detail_controller.dart';
import 'package:phoenix_plevor_check/utils/app_variable.dart';
import 'package:phoenix_plevor_check/utils/dialog/complete_job_dialog/complete_description_dialog.dart';
import 'package:phoenix_plevor_check/utils/dialog/complete_job_dialog/final_confirm_complete_job_dialog.dart';
import 'package:phoenix_plevor_check/utils/loading/loading_utils.dart';

class CompleteJobDialogController extends GetxController {
  final JobAction jobAction;
  final EquipmentRepository repository;

  CompleteJobDialogController({required this.jobAction, required this.repository});

  Rxn<CompleteJobFormModel> completeJobForm = Rxn<CompleteJobFormModel>();

  final TextEditingController descriptionTextEditingController = TextEditingController();
  RxBool isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    repository.getCompleteJobForm(jobId: jobAction.jobId ?? '').then((value) {
      completeJobForm.value = value;
      mapTextEditingController();
      isLoading.value = false;
    }).catchError((e) {
      isLoading.value = false;
      Get.back();
      LoadingUtils.showError(e);
    });
  }

  void mapTextEditingController() {
    completeJobForm.value?.form?.forEach((element) {
      if (element.formType == FormType.text || element.formType == FormType.comment) {
        element.controller = TextEditingController();
      }
    });
  }

  void completeJob() async {
    LoadingUtils.showLoading();
    try {
      await repository.completeJob(
        request: completeJobForm.value ?? CompleteJobFormModel(),
        equipmentId: jobAction.eqId ?? '',
        jobId: jobAction.jobId ?? '',
        description: descriptionTextEditingController.text,
      );
      AppVariable.shouldRefreshEquipmentList = true;
      AppVariable.shouldRefreshHome = true;
      AppVariable.shouldRefreshSearchList = true;
      Get.back();
      var equipmentDetailController = Get.find<EquipmentDetailController>();
      await equipmentDetailController.refreshData();
      LoadingUtils.hideLoading();
      LoadingUtils.showMessage('K_83'.tr);
    } catch (e) {
      LoadingUtils.showLoading();
      LoadingUtils.showError(e);
    }
  }

  void nextToDescription() {
    Get.back();
    Get.dialog(
      CompleteDescriptionDialog(
              model: completeJobForm.value!,
              controller: this,
            ),
    );
  }

  void nextToFinally() {
    Get.back();
    Get.dialog(
      FinalConfirmCompleteJobDialog(
              model: completeJobForm.value!,
              controller: this,
            ),
    );
  }

  @override
  void onClose() {
    super.onClose();
    completeJobForm.value?.form?.forEach((element) {
      if (element.formType == FormType.text || element.formType == FormType.comment) {
        element.controller?.dispose();
      }
    });
  }
}
