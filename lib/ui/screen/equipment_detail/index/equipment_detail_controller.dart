import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:phoenix_plevor_check/data_controller.dart';
import 'package:phoenix_plevor_check/domain/equipment_repository.dart';
import 'package:phoenix_plevor_check/model/equipment/interval_model.dart';
import 'package:phoenix_plevor_check/model/equipment/person_model.dart';
import 'package:phoenix_plevor_check/model/equipment/position_model.dart';
import 'package:phoenix_plevor_check/ui/screen/add_new_equipment/editing_data_equipment/widget/documents_dialog.dart';
import 'package:phoenix_plevor_check/ui/screen/equipment_detail/info/detail/widgets/brady_printer.dart';
import 'package:phoenix_plevor_check/ui/screen/home/home_controller.dart';
import 'package:phoenix_plevor_check/utils/app_variable.dart';
import 'package:phoenix_plevor_check/utils/dialog/add_notice_dialog.dart';
import 'package:phoenix_plevor_check/utils/dialog/adjust_category/adjust_category_dialog.dart';
import 'package:phoenix_plevor_check/utils/dialog/adjust_location_dialog.dart';
import 'package:phoenix_plevor_check/utils/dialog/confirm_dialog.dart';
import 'package:phoenix_plevor_check/utils/dialog/equipment_actions/select_position_dialog.dart';
import 'package:phoenix_plevor_check/utils/dialog/ok_dialog.dart';
import 'package:phoenix_plevor_check/utils/dialog/operator_equipments_dialog.dart';
import 'package:phoenix_plevor_check/utils/dialog/search_operator_dialog.dart';
import 'package:phoenix_plevor_check/utils/extension/string_extension.dart';
import 'package:phoenix_plevor_check/utils/keyboard/keyboard_utils.dart';
import 'package:phoenix_plevor_check/utils/loading/loading_utils.dart';
import 'package:phoenix_plevor_check/utils/routes/app_navigators.dart';

import 'equipment_detail_binding.dart';

class EquipmentDetailController extends GetxController {
  EquipmentDetailController(this._repository);

  final EquipmentDetailBinding binding = EquipmentDetailBinding();

  final EquipmentRepository _repository;
  final DataController _dataController = Get.find<DataController>();

  String equipmentId = '';
  VoidCallback? onBack;

  late List<String> menuActions;

  @override
  void onInit() async {
    super.onInit();
    menuActions = _dataController.user?.equipmentPermission?.u == true
        ? [
            'K_116'.tr,
            'K_133'.tr,
            'K_143'.hardCode(),
          ]
        : [
            'K_143'.hardCode(),
          ];
    _getArguments();
    await getData();
  }

  void mapData() {
    if (binding.model.value?.job?.isEmpty == true ||
        binding.model.value?.job == null) {
      return;
    }
    binding.selectedIntervalTime.value = binding.model.value?.getIntervalTime();
    binding.selectedIntervalNumber.value =
        binding.model.value?.getIntervalNumber();
  }

  Future<void> refreshData() async {
    LoadingUtils.showLoading();
    try {
      binding.model.value =
          await _repository.getDetail(equipmentId: equipmentId);
      // binding.properties.value = await _repository.getProperties(equipmentId: equipmentId);
      // binding.documents.value = await _repository.getDocuments(equipmentId: equipmentId);
      binding.histories.value =
          await _repository.getHistories(equipmentId: equipmentId);
      LoadingUtils.hideLoading();
    } catch (e) {
      LoadingUtils.hideLoading();
      LoadingUtils.showError(e);
    }
  }

  @override
  void onClose() {
    binding.searchOperatorController.dispose();
    binding.noticeController.dispose();
    binding.signatureController.dispose();
    super.onClose();
  }

  _getArguments() {
    equipmentId = Get.arguments['equipmentId'] as String;
    onBack = Get.arguments['onBack'] as VoidCallback?;
  }

  Future<void> getData() async {
    LoadingUtils.showLoading();
    try {
      binding.model.value =
          await _repository.getDetail(equipmentId: equipmentId);
      _getProperties();
      loadDocuments();
      _getHistories();
      mapData();
      LoadingUtils.hideLoading();
    } catch (e) {
      LoadingUtils.hideLoading();
      LoadingUtils.showError(e, duration: const Duration(seconds: 6));
    }
  }

  Future<void> _getProperties() async {
    try {
      binding.properties.value =
          await _repository.getProperties(equipmentId: equipmentId);
    } catch (e) {
      LoadingUtils.showError(e, duration: const Duration(seconds: 6));
    }
  }

  Future<void> _getDocuments() async {
    try {
      binding.documents.value =
          await _repository.getDocuments(equipmentId: equipmentId);
    } catch (e) {
      LoadingUtils.showError(e, duration: const Duration(seconds: 6));
    }
  }

  Future<void> loadDocuments() async {
    LoadingUtils.showLoading();
    try {
      binding.documents.value =
          await _repository.getDocuments(equipmentId: equipmentId);
      binding.documents.refresh();
      LoadingUtils.hideLoading();
    } catch (e) {
      LoadingUtils.hideLoading();
      LoadingUtils.showError(e, duration: const Duration(seconds: 6));
    }
  }

  Future<void> _getHistories() async {
    try {
      binding.histories.value =
          await _repository.getHistories(equipmentId: equipmentId);
    } catch (e) {
      LoadingUtils.showError(e, duration: const Duration(seconds: 6));
    }
  }

  void showOperatorEquipments() {
    var operator = binding.model.value?.operator?.first;
    if (operator == null) {
      LoadingUtils.showError('K_55'.tr);
      return;
    }
    LoadingUtils.showLoading();
    _repository
        .getListEquipmentByOperator(
            operatorId: operator.id ?? '', operatorType: operator.type ?? '')
        .then((value) {
      LoadingUtils.hideLoading();
      binding.operatorEquipments.value = value;
      Get.dialog(const OperatorEquipmentsDialog());
    }).catchError((onError) {
      LoadingUtils.hideLoading();
      LoadingUtils.showError(onError);
    });
  }

  //REGION HANDOUT ACTION
  void handOutEquipment() async {
    LoadingUtils.showLoading();
    try {
      binding.hrAll = await _repository.getHRAll();
      binding.filterHR.value = binding.hrAll;
      binding.positionTree = await _repository.getPositionTree();
      binding.filterPosition.value = binding.positionTree;
      LoadingUtils.hideLoading();
      Get.dialog(const SelectOperatorDialog());
    } catch (e) {
      LoadingUtils.hideLoading();
      LoadingUtils.showError(e);
    }
  }

  void searchOperator() {
    var keyword = binding.searchOperatorController.text;
    if (keyword.isEmpty) {
      return;
    }
    // reduce hr all by keyword
    binding.filterHR.value = binding.hrAll
        .where((element) =>
            element.getFullName().toLowerCase().contains(keyword.toLowerCase()))
        .toList();
    // reduce position tree by keyword
    binding.filterPosition.value = binding.positionTree
        .where((element) =>
            element.title?.toLowerCase().contains(keyword.toLowerCase()) ??
            false)
        .toList();
  }

  void selectOperator({PersonModel? person, PositionModel? position}) {
    if (person != null) {
      binding.operatorId = person.id ?? '';
      binding.operatorType = '0';
    }
    if (position != null) {
      binding.operatorId = position.id ?? '';
      binding.operatorType = '1';
    }
    AppNavigators.gotoEquipmentSigning();
  }

  void executeHandout() async {
    LoadingUtils.showLoading();
    var exportedImg = await binding.signatureController.toPngBytes();
    try {
      await _repository.handoutEquipment(
        equipmentId: equipmentId,
        operatorId: binding.operatorId,
        operatorType: binding.operatorType,
        signature: exportedImg ?? Uint8List(0),
      );
      await refreshData();
      LoadingUtils.hideLoading();
      LoadingUtils.showMessage('K_61'.tr);
      Get.close(2);
      binding.signatureController.clear();
    } catch (e) {
      LoadingUtils.hideLoading();
      LoadingUtils.showError(e);
    }
  }

  //ENDREGION HANDOUT ACTION

  //REGION ADJUST LOCATION
  Future<void> adjustLocation() async {
    LoadingUtils.showLoading();
    try {
      binding.coverLocations.value = await _repository.loadLocations();
      await refreshData();
      LoadingUtils.hideLoading();
      Get.dialog(const AdjustLocationDialog());
    } catch (e) {
      LoadingUtils.hideLoading();
      LoadingUtils.showError(e);
    }
  }

  void getLocationsById() {
    LoadingUtils.showLoading();
    _repository
        .loadLocationsById(locationId: binding.coverLocationId)
        .then((value) {
      LoadingUtils.hideLoading();
      binding.locations.value = value;
      binding.hasLocations.value = value.isNotEmpty;
    }).catchError((onError) {
      LoadingUtils.hideLoading();
      LoadingUtils.showError(onError);
    });
  }

  void selectLocation() async {
    LoadingUtils.showLoading();
    try {
      await _repository.adjustLocation(
        equipmentId: equipmentId,
        locationId: binding.locationId,
      );
      await refreshData();
      LoadingUtils.hideLoading();
      LoadingUtils.showMessage('K_69'.tr);
      Get.close(2);
    } catch (e) {
      LoadingUtils.hideLoading();
      LoadingUtils.showError(e);
    }
  }

  //ENDREGION ADJUST LOCATION

  //REGION ADD NOTE
  void addNote() {
    Get.dialog(const AddNoticeDialog());
  }

  void saveNotice() async {
    KeyboardUtils.hideKeyboard();
    LoadingUtils.showLoading();
    try {
      await _repository.saveNote(
        equipmentId: equipmentId,
        filePath: binding.filePath,
        description: binding.noticeController.text,
      );
      await refreshData();
      LoadingUtils.hideLoading();
      //Clear data
      binding.noticeController.clear();
      binding.filePath = null;
      binding.fileName.value = null;
      LoadingUtils.showMessage('K_73'.tr);
      Get.close(1);
    } catch (e) {
      LoadingUtils.hideLoading();
      LoadingUtils.showError(e);
    }
  }

  //ENDREGION ADD NOTE

  //JOB ACTIONS
  void executeAction({required String jobId, required String action}) async {
    LoadingUtils.showLoading();
    try {
      await _repository.equipmentExecute(
        equipmentId: equipmentId,
        jobId: jobId,
        action: action,
      );
      await refreshData();
      AppVariable.shouldRefreshEquipmentList = true;
      AppVariable.shouldRefreshHome = true;
      LoadingUtils.hideLoading();
      LoadingUtils.showMessage('K_74'.tr);
      AppVariable.shouldRefreshSearchList = true;
    } catch (e) {
      LoadingUtils.hideLoading();
      LoadingUtils.showError(e);
    }
  }

  void takeBackEquipment() async {
    LoadingUtils.showLoading();
    try {
      await _repository.takeBackEquipment(equipmentId: equipmentId);
      await refreshData();
      LoadingUtils.hideLoading();
      LoadingUtils.showMessage('K_77'.tr);
    } catch (e) {
      LoadingUtils.hideLoading();
      LoadingUtils.showError(e);
    }
  }

  void instantRepair() async {
    LoadingUtils.showLoading();
    try {
      var message = await _repository.instantRepair(equipmentId: equipmentId);
      await refreshData();
      LoadingUtils.hideLoading();
      Get.dialog(
        OkDialog(content: message),
      );
      // show message dialog
    } catch (e) {
      LoadingUtils.hideLoading();
      LoadingUtils.showError(e);
    }
  }

  void selectPositionForWarrantyRepair({required String title}) {
    Get.dialog(SelectPositionDialog(
      positions: binding.model.value?.repairPosition ?? [],
      onSelected: (operatorId) {
        Get.dialog(
          ConfirmDialog(
            title: title,
            content: 'K_97'.tr,
            onConfirm: () {
              Get.back();
              warrantyRepair(operatorId: operatorId);
            },
          ),
        );
      },
    ));
  }

  Future<void> warrantyRepair({required String operatorId}) async {
    LoadingUtils.showLoading();
    try {
      await _repository.warrantyRepair(
        equipmentId: equipmentId,
        operatorId: operatorId,
      );
      await refreshData();
      LoadingUtils.hideLoading();
      LoadingUtils.showMessage(
        'K_98'.tr,
      );
    } catch (e) {
      LoadingUtils.hideLoading();
      LoadingUtils.showError(e);
    }
  }

  void selectPositionForRegularRepair({required String title}) {
    Get.dialog(SelectPositionDialog(
      positions: binding.model.value?.repairPosition ?? [],
      onSelected: (operatorId) {
        Get.dialog(
          ConfirmDialog(
            title: title,
            content: 'K_99'.tr,
            onConfirm: () {
              Get.back();
              regularRepair(operatorId: operatorId);
            },
          ),
        );
      },
    ));
  }

  Future<void> regularRepair({required String operatorId}) async {
    LoadingUtils.showLoading();
    try {
      await _repository.regularRepair(
        equipmentId: equipmentId,
        operatorId: operatorId,
      );
      await refreshData();
      LoadingUtils.hideLoading();
      LoadingUtils.showMessage(
        'K_100'.tr,
      );
    } catch (e) {
      LoadingUtils.hideLoading();
      LoadingUtils.showError(e);
    }
  }

  void delete({required String title}) {
    Get.dialog(
      ConfirmDialog(
        title: title,
        content: 'K_104'.tr,
        onConfirm: () {
          LoadingUtils.showLoading();
          _repository.delete(equipmentId: equipmentId).then((value) {
            LoadingUtils.hideLoading();
            LoadingUtils.showMessage('K_105'.tr);
            AppVariable.shouldRefreshEquipmentList = true;
            AppVariable.shouldRefreshHome = true;
            AppVariable.shouldRefreshSearchList = true;
            Get.close(2);
          }).catchError((onError) {
            LoadingUtils.hideLoading();
            LoadingUtils.showError(onError);
          });
        },
      ),
    );
  }

  Future<void> onAdjustCategory() async {
    LoadingUtils.showLoading();
    try {
      binding.categoryEquipments.value =
          await _repository.loadCategoryEquipments();
      binding.searchedCategories.value = [...binding.categoryEquipments];
      LoadingUtils.hideLoading();
      Get.back();
      Get.dialog(const AdjustCategoryDialog());
    } catch (e) {
      LoadingUtils.hideLoading();
      LoadingUtils.showError(e);
    }
  }

  // Call the API
  void adjustCategory({required String categoryId}) {
    LoadingUtils.showLoading();
    _repository
        .adjustCategory(equipmentId: equipmentId, categoryId: categoryId)
        .then((value) {
      LoadingUtils.hideLoading();
      LoadingUtils.showMessage('K_108'.tr);
      AppVariable.shouldRefreshEquipmentList = true;
      AppVariable.shouldRefreshHome = true;
      AppVariable.shouldRefreshSearchList = true;
      refreshData();
      Get.back();
      Get.back();
    }).catchError((onError) {
      LoadingUtils.hideLoading();
      LoadingUtils.showError(onError);
    });
  }

  //ADJUST DUEDATE
  Future<void> adjustDueDate(
      {required DateTime date, required String jobId}) async {
    LoadingUtils.showLoading();
    var dateStr = DateFormat('yyyy-MM-dd').format(date);
    try {
      await _repository.adjustDueDate(
        equipmentId: equipmentId,
        date: dateStr,
        jobId: jobId,
      );
      await refreshData();
      AppVariable.shouldRefreshEquipmentList = true;
      AppVariable.shouldRefreshHome = true;
      AppVariable.shouldRefreshSearchList = true;
      LoadingUtils.hideLoading();
      LoadingUtils.showMessage('K_102'.tr);
    } catch (e) {
      LoadingUtils.hideLoading();
      LoadingUtils.showError(e);
    }
  }

  Future<void> adjustInterval({required String jobId}) async {
    LoadingUtils.showLoading();
    try {
      await _repository.adjustInterval(
        equipmentId: equipmentId,
        intervalNumber: binding.selectedIntervalNumber.value ?? IntervalModel(),
        intervalTime: binding.selectedIntervalTime.value ?? IntervalModel(),
        jobId: jobId,
      );
      await refreshData();
      AppVariable.shouldRefreshEquipmentList = true;
      AppVariable.shouldRefreshHome = true;
      AppVariable.shouldRefreshSearchList = true;
      LoadingUtils.hideLoading();
      LoadingUtils.showMessage('K_103'.tr);
    } catch (e) {
      LoadingUtils.hideLoading();
      LoadingUtils.showError(e);
    }
  }

  void onMenuActionsSelect(String choice) {
    if (choice == 'K_116'.tr) {
      onEdit();
    } else if (choice == 'K_133'.tr) {
      uploadDocument();
    } else if (choice == 'K_143'.hardCode()) {
      Get.dialog(BradyPrinterDialog(
          qrCode: binding.model.value!.qr!,
          qrSettings: binding.model.value!.qrSettings!));
    }
  }

  void onEdit() async {
    LoadingUtils.showLoading();
    try {
      var forms = await _repository.getEquipmentForm(equipmentId: equipmentId);
      LoadingUtils.hideLoading();
      bool? saveData = await AppNavigators.gotoEditingDataEquipment(
        equipmentId: equipmentId,
        forms: forms,
        isFromDetail: true,
      );
      if (saveData == true) {
        await refreshData();
      }
    } catch (e) {
      LoadingUtils.hideLoading();
      LoadingUtils.showError(e);
    }
  }

  void uploadDocument() {
    Get.dialog(const DocumentsDialog());
  }

  void reactiveEquipment() async {
    LoadingUtils.showLoading();
    try {
      await _repository.reactiveEquipment(equipmentId: equipmentId);
      await refreshData();
      LoadingUtils.hideLoading();
      LoadingUtils.showMessage('K_138'.hardCode());
      Get.find<HomeController>().getOverview(isRefresh: true);
    } catch (e) {
      LoadingUtils.hideLoading();
      LoadingUtils.showError(e);
    }
  }

  void createPendingJob({required String jobId}) async {
    LoadingUtils.showLoading();
    try {
      await _repository.inactiveJob(equipmentId: equipmentId, jobId: jobId);
      await refreshData();
      LoadingUtils.hideLoading();
      LoadingUtils.showMessage('K_156'.hardCode());
    } catch (e) {
      LoadingUtils.hideLoading();
      LoadingUtils.showError(e);
    }
  }

  void resetData() {
    binding.searchedCategories.clear();
    binding.searchedCategories.value = [...binding.categoryEquipments];
    binding.searchedCategories.refresh();
  }

  void searchCategory() {
    if (binding.searchCategoryController.text.isEmpty) {
      binding.searchedCategories = binding.categoryEquipments;
      return;
    }
    binding.searchedCategories.value = binding.categoryEquipments
        .where((element) =>
            element.name?.toLowerCase().contains(
                binding.searchCategoryController.text.toLowerCase()) ??
            false)
        .toList();
    binding.searchedCategories.refresh();
  }

  void adjustOperator(
      {required String operatorId, required String operatorType}) async {
    LoadingUtils.showLoading();
    try {
      await _repository.adjustOperator(
        equipmentId: equipmentId,
        operatorId: operatorId,
        operatorType: operatorType,
      );
      await refreshData();
      LoadingUtils.hideLoading();
      LoadingUtils.showMessage('K_157'.hardCode());
    } catch (e) {
      LoadingUtils.hideLoading();
      LoadingUtils.showError(e);
    }
  }

  void adjustOperatorRecognition(
      {required String operatorId, required String operatorType}) async {
    LoadingUtils.showLoading();
    try {
      await _repository.adjustEquipmentRecognition(
        equipmentId: equipmentId,
        operatorId: operatorId,
        operatorType: operatorType,
      );
      await refreshData();
      LoadingUtils.hideLoading();
      LoadingUtils.showMessage('K_158'.hardCode());
    } catch (e) {
      LoadingUtils.hideLoading();
      LoadingUtils.showError(e);
    }
  }
}
