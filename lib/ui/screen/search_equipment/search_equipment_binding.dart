import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:phoenix_plevor_check/data/repository/search_repository_impl.dart';
import 'package:phoenix_plevor_check/domain/search_repository.dart';
import 'package:phoenix_plevor_check/model/equipment/position_model.dart';
import 'package:phoenix_plevor_check/model/equipment_model.dart';
import 'package:phoenix_plevor_check/model/search/hr_assigned_model.dart';

import 'search_equipment_controller.dart';

class SearchEquipmentBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SearchRepository>(() => SearchRepositoryImpl());
    Get.lazyPut(() => SearchEquipmentController(Get.find()));
  }

  final searchController = TextEditingController();
  final searchOperatorController = TextEditingController();

  RxList<EquipmentModel> equipments = RxList();
  RxList<EquipmentModel> activeEquipments = RxList();
  RxList<EquipmentModel> archievedEquipments = RxList();

  RxList<HRAssignModel> hrAssignedList = RxList();
  RxList<PositionModel> positionAssignedList = RxList();
  RxList<HRAssignModel> filterHR = RxList();
  RxList<PositionModel> filterPosition = RxList();

  RxString sortBy = 'K_17'.tr.obs;
  RxBool isAscending = true.obs;
  RxBool isSorting = false.obs;
  RxBool isSearchByOperator = false.obs;
  RxBool isSearchByPersonName = false.obs;
  RxBool isSearchByPosition = false.obs;

  Rxn<HRAssignModel> selectedPerson = Rxn<HRAssignModel>();
  Rxn<PositionModel> selectedPosition = Rxn<PositionModel>();

  int activePage = 1;
  int archivedPage = 1;

  bool hasNextPageActiveList = false;
  bool hasNextPageArchievedPage = false;

  RxnString resultFoundActive = RxnString();
  RxnString resultFoundArchieved = RxnString();

  RxInt bottomNavIndex = 0.obs;
}
