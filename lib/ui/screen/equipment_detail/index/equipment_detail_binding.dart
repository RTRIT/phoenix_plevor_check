import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:phoenix_plevor_check/data/repository/equipment_repository_impl.dart';
import 'package:phoenix_plevor_check/domain/equipment_repository.dart';
import 'package:phoenix_plevor_check/model/equipment/category_quipment_model.dart';
import 'package:phoenix_plevor_check/model/equipment/cover_location_model.dart';
import 'package:phoenix_plevor_check/model/equipment/document_model.dart';
import 'package:phoenix_plevor_check/model/equipment/equipment_detail_model.dart';
import 'package:phoenix_plevor_check/model/equipment/history_model.dart';
import 'package:phoenix_plevor_check/model/equipment/interval_model.dart';
import 'package:phoenix_plevor_check/model/equipment/location_model.dart';
import 'package:phoenix_plevor_check/model/equipment/person_model.dart';
import 'package:phoenix_plevor_check/model/equipment/position_model.dart';
import 'package:phoenix_plevor_check/model/equipment/property_model.dart';
import 'package:phoenix_plevor_check/model/equipment_model.dart';
import 'package:signature/signature.dart';

import 'equipment_detail_controller.dart';

class EquipmentDetailBinding extends Bindings {
  String? tag;

  Rxn<EquipmentDetailModel> model = Rxn(null);
  RxList<PropertyModel> properties = RxList([]);
  RxList<DocumentModel> documents = RxList([]);
  RxList<HistoryModel> histories = RxList([]);

  //FOR MENU ACTIONS
  RxList<EquipmentModel> operatorEquipments = RxList([]);

  //FOR SEARCH OPERATOR
  var searchOperatorController = TextEditingController();
  List<PersonModel> hrAll = <PersonModel>[].obs;
  RxList<PersonModel> filterHR = <PersonModel>[].obs;

  List<PositionModel> positionTree = <PositionModel>[].obs;
  RxList<PositionModel> filterPosition = <PositionModel>[].obs;
  RxBool isSearchByPersonName = true.obs;
  RxBool isSearchByPosition = false.obs;

  String operatorId = '';
  String operatorType = ''; // 0: person, 1: position
  //SIGNING SCREEN
  SignatureController signatureController = SignatureController(
    penStrokeWidth: 5,
    penColor: Colors.black,
    exportBackgroundColor: Colors.grey[300],
  );

  // END SEARCH OPERATOR

  // FOR ADJUST LOCATION
  RxList<CoverLocation> coverLocations = RxList([]);
  RxList<LocationModel> locations = RxList([]);
  RxBool hasLocations = false.obs;

  String coverLocationId = '';
  String locationId = '';
  // END ADJUST LOCATION

  //region FOR ADD NOTICE
  final TextEditingController noticeController = TextEditingController();
  String? filePath;
  RxnString fileName = RxnString(null);
  FilePickerResult? result;
  //endregion FOR ADD NOTICE

  //region ADJUST CATEGORY
  RxList<CategoryEquipmentModel> categoryEquipments = RxList([]);
  RxList<CategoryEquipmentModel> searchedCategories = RxList([]);
  //endregion ADJUST CATEGORY

  //region ADJUST INTERVAL
  Rxn<IntervalModel> selectedIntervalNumber = Rxn(null);
  Rxn<IntervalModel> selectedIntervalTime = Rxn(null);

  final TextEditingController searchCategoryController = TextEditingController();

  @override
  void dependencies() {
    Get.lazyPut<EquipmentRepository>(() => EquipmentRepositoryImpl());
    Get.lazyPut(() => EquipmentDetailController(Get.find()),tag: tag);
  }

  EquipmentDetailBinding({
    this.tag,
  });
}
