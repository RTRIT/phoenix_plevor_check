import 'dart:typed_data';

import 'package:flutter/foundation.dart';
import 'package:phoenix_plevor_check/data/response/equipment_list_response.dart';
import 'package:phoenix_plevor_check/model/equipment/category_quipment_model.dart';
import 'package:phoenix_plevor_check/model/equipment/complete/complete_job_form_model.dart';
import 'package:phoenix_plevor_check/model/equipment/complete/form_model.dart';
import 'package:phoenix_plevor_check/model/equipment/complete/form_value.dart';
import 'package:phoenix_plevor_check/model/equipment/cover_location_model.dart';
import 'package:phoenix_plevor_check/model/equipment/document_model.dart';
import 'package:phoenix_plevor_check/model/equipment/equipment_detail_model.dart';
import 'package:phoenix_plevor_check/model/equipment/history_model.dart';
import 'package:phoenix_plevor_check/model/equipment/interval_model.dart';
import 'package:phoenix_plevor_check/model/equipment/location_model.dart';
import 'package:phoenix_plevor_check/model/equipment/manufacture_model.dart';
import 'package:phoenix_plevor_check/model/equipment/person_model.dart';
import 'package:phoenix_plevor_check/model/equipment/position_model.dart';
import 'package:phoenix_plevor_check/model/equipment/property_model.dart';
import 'package:phoenix_plevor_check/model/equipment/qr_scan_response.dart';
import 'package:phoenix_plevor_check/model/equipment/recently_used_category.dart';
import 'package:phoenix_plevor_check/model/equipment/wizard_info_model.dart';
import 'package:phoenix_plevor_check/model/equipment_model.dart';
import 'package:phoenix_plevor_check/model/overview_model.dart';
import 'package:phoenix_plevor_check/utils/enum/equipment_status.dart';

abstract class EquipmentRepository {
  Future<OverviewModel> getOverview({bool? refresh = false});

  Future<EquipmentListResponse> getEquipmentList({
    required EquipmentStatus status,
    required int page,
  });

  Future<EquipmentDetailModel> getDetail({required String equipmentId});

  Future<List<PropertyModel>> getProperties({required String equipmentId});

  Future<List<DocumentModel>> getDocuments({required String equipmentId});

  Future<List<HistoryModel>> getHistories({required String equipmentId});

  Future<void> equipmentExecute({
    required String equipmentId,
    required String jobId,
    required String action,
  });

  Future<List<EquipmentModel>> getListEquipmentByOperator({
    required String operatorId,
    required String operatorType,
  });

  Future<List<PersonModel>> getHRAll();

  Future<List<PositionModel>> getPositionTree();

  Future<void> handoutEquipment({
    required String equipmentId,
    required String operatorId,
    required String operatorType,
    required Uint8List signature,
  });

  Future<void> adjustOperator({
    required String equipmentId,
    required String operatorId,
    required String operatorType,
  });

  Future<void> adjustEquipmentRecognition({
    required String equipmentId,
    required String operatorId,
    required String operatorType,
  });

  Future<List<CoverLocation>> loadLocations();

  Future<List<CategoryEquipmentModel>> loadCategoryEquipments();

  Future<List<LocationModel>> loadLocationsById({required String locationId});

  Future<void> adjustLocation({
    required String equipmentId,
    required String locationId,
  });

  Future<void> saveNote({
    required String equipmentId,
    required String? filePath,
    required String description,
  });

  Future<void> takeBackEquipment({
    required String equipmentId,
  });

  Future<CompleteJobFormModel> getCompleteJobForm({required String jobId});

  Future<dynamic> completeJob({
    required CompleteJobFormModel request,
    required String equipmentId,
    required String jobId,
    String? description,
  });

  Future<String> instantRepair({
    required String equipmentId,
  });

  Future<void> warrantyRepair({
    required String equipmentId,
    required String operatorId,
  });

  Future<void> regularRepair({
    required String equipmentId,
    required String operatorId,
  });

  Future<void> delete({required String equipmentId});

  Future<void> adjustCategory({required String equipmentId, required categoryId});

  Future<QrScanResponse> getByQRCode({required String qrCode});

  Future<void> reassignRFIDChip({required String equipmentId, required String rfid});

  Future<void> deleteRFID({required String equipmentId});

  Future<EquipmentDetailModel> getDetailByRFID({required String rfid});

  Future<void> adjustInterval({
    required String equipmentId,
    required String jobId,
    required IntervalModel intervalNumber,
    required IntervalModel intervalTime,
  });

  Future<void> adjustDueDate({
    required String equipmentId,
    required String date,
    required String jobId,
  });

  Future<WizardInfo> getWizardInfo({required String categoryId});

  Future<int?> saveWizard({
    required String categoryId,
    required String photoId,
    required String name,
    required String code,
  });

  Future<List<FormModel>> getEquipmentForm({required String equipmentId});

  Future<List<ManufacturerModel>> getManufacturer();

  Future<List<RecentlyUsedCategory>> getRecentlyUsedCategory();

  Future<void> uploadPhoto({
    required String filePath,
    required String equipmentId,
  });

  Future<List<FormValue>> loadPhotos({required String equipmentId});

  Future<void> deletePhoto({required String photoID});

  Future<List<FormValue>> loadLinkedIO();

  Future<List<FormValue>> loadLinkedEquipment();

  Future<void> saveEquipment({
    required List<FormModel> forms,
    required String equipmentId,
  });

  Future<void> uploadDocument({
    required String filePath,
    required String equipmentId,
    required String name,
    required String remark,
    required String issueDate,
    required String type,
    required String version,
  });

  Future<void> deleteDocument({required String documentId});

  Future<void> reactiveEquipment({required String equipmentId});

  Future<List<FormValue>> searchLinkedEquipments({required String keyword});

  Future<void> inactiveJob({required String jobId, required String equipmentId});
}
