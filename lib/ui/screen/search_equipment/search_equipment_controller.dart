import 'package:get/get.dart';
import 'package:phoenix_plevor_check/data/response/equipment_list_response.dart';
import 'package:phoenix_plevor_check/domain/search_repository.dart';
import 'package:phoenix_plevor_check/model/equipment/position_model.dart';
import 'package:phoenix_plevor_check/model/search/hr_assigned_model.dart';
import 'package:phoenix_plevor_check/utils/app_const.dart';
import 'package:phoenix_plevor_check/utils/app_variable.dart';
import 'package:phoenix_plevor_check/utils/keyboard/keyboard_utils.dart';
import 'package:phoenix_plevor_check/utils/loading/loading_utils.dart';
import 'package:phoenix_plevor_check/utils/routes/app_navigators.dart';

import 'search_equipment_binding.dart';

class SearchEquipmentController extends GetxController {
  final SearchEquipmentBinding binding = SearchEquipmentBinding();

  final SearchRepository _searchRepository;

  SearchEquipmentController(this._searchRepository);

  bool firstTimeSearch = true;

  @override
  void onInit() {
    super.onInit();
    ever(binding.bottomNavIndex, (callback) {
      if (firstTimeSearch) {
        onFirstSearch();
        firstTimeSearch = false;
      }
    });
  }

  void onFirstSearch() async {
    LoadingUtils.showLoading();
    var value = await handlingSearch();
    try {
      if (binding.bottomNavIndex.value == 0) {
        binding.activeEquipments.clear();
        binding.activeEquipments.addAll(value.equipmentList);
        binding.resultFoundActive.value = value.total?.toString();
      } else {
        binding.archievedEquipments.clear();
        binding.archievedEquipments.addAll(value.equipmentList);
        binding.resultFoundArchieved.value = value.total?.toString();
      }
      LoadingUtils.hideLoading();
    } catch (e) {
      LoadingUtils.hideLoading();
      LoadingUtils.showError(e);
    }
  }

  void assignResultFound(String? total) {
    if (binding.bottomNavIndex.value == 0) {
      binding.resultFoundActive.value = total;
    } else {
      binding.resultFoundArchieved.value = total;
    }
  }

  void clearData() {
    binding.selectedPerson.value = null;
    binding.selectedPosition.value = null;
    binding.resultFoundArchieved.value = null;
    binding.resultFoundActive.value = null;
    binding.activePage = 1;
    binding.archivedPage = 1;
    binding.equipments.clear();
    binding.activeEquipments.clear();
    binding.archievedEquipments.clear();
    firstTimeSearch = true;
  }

  void searchEquipment() {
    KeyboardUtils.hideKeyboard();
    var value = binding.searchController.text;
    if (value.isEmpty) {
      binding.equipments.clear();
      return;
    }
    LoadingUtils.showLoading();
    _searchRepository
        .searchEquipment(
      keyword: value,
      isArchived: binding.bottomNavIndex.value == 1,
      page: binding.bottomNavIndex.value == 1
          ? binding.activePage
          : binding.archivedPage,
    )
        .then((value) {
      LoadingUtils.hideLoading();
      if (binding.bottomNavIndex.value == 0) {
        binding.activeEquipments.clear();
        binding.activeEquipments.addAll(value.equipmentList);
      } else {
        binding.archievedEquipments.clear();
        binding.archievedEquipments.addAll(value.equipmentList);
      }
      assignResultFound(value.total?.toString() ?? '');
      hasNextPage(res: value);
      // sortByAlphabet();
    }).catchError((e) {
      LoadingUtils.hideLoading();
      LoadingUtils.showError(e);
    });
  }

  void splitEquipmentsIntoActiveAndArchieved() {
    binding.activeEquipments.clear();
    binding.archievedEquipments.clear();
    for (var element in binding.equipments) {
      if (element.archived == '0') {
        binding.activeEquipments.add(element);
      } else {
        binding.archievedEquipments.add(element);
      }
    }
  }

  void sortByAlphabet() {
    if (binding.isSorting.isTrue) {
      return;
    } else {
      binding.isSorting.value = true;
      //SORT BY NAME
      if (binding.sortBy.value == 'K_17'.tr) {
        if (binding.isAscending.value) {
          binding.equipments.sort((a, b) => a.name!.compareTo(b.name!));
        } else {
          binding.equipments.sort((a, b) => b.name!.compareTo(a.name!));
        }
      } else {
        // SORT BY CODE
        if (binding.isAscending.value) {
          binding.equipments.sort((a, b) => a.code!.compareTo(b.code!));
        } else {
          binding.equipments.sort((a, b) => b.code!.compareTo(a.code!));
        }
      }
      binding.isSorting.value = false;
    }
    splitEquipmentsIntoActiveAndArchieved();
  }

  void refreshDataAfterBack() {
    clearData();
    onFirstSearch();
  }

  void onItemTap({required String id}) {
    AppNavigators.gotoEquipmentDetail(equipmentId: id)?.then((value) {
      if (AppVariable.shouldRefreshSearchList) {
        refreshDataAfterBack();
        AppVariable.shouldRefreshSearchList = false;
      }
    });
  }

  Future<void> getOperators() async {
    LoadingUtils.showLoading();
    try {
      binding.hrAssignedList.value = await _searchRepository.getHRAssigned();
      binding.filterHR.value = binding.hrAssignedList;
      binding.positionAssignedList.value =
          await _searchRepository.getPositionAssigned();
      binding.filterPosition.value = binding.positionAssignedList;
      LoadingUtils.hideLoading();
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
    binding.filterHR.value = binding.hrAssignedList
        .where((element) =>
            element.name != null &&
            element.name!.toLowerCase().contains(keyword.toLowerCase()))
        .toList();
    // reduce position tree by keyword
    binding.filterPosition.value = binding.positionAssignedList
        .where((element) =>
            element.title?.toLowerCase().contains(keyword.toLowerCase()) ??
            false)
        .toList();
  }

  Future<EquipmentListResponse> handlingSearch() async {
    var res = await _searchRepository.searchEquipment(
      keyword: binding.searchController.text,
      page: binding.bottomNavIndex.value == 0
          ? binding.activePage
          : binding.archivedPage,
      isArchived: binding.bottomNavIndex.value == 1,
      person: binding.selectedPerson.value,
      position: binding.selectedPosition.value,
    );
    return res;
  }

  void hasNextPage({required EquipmentListResponse res}) {
    if (binding.bottomNavIndex.value == 0) {
      if (res.equipmentList.length == AppConst.limit) {
        binding.hasNextPageActiveList = true;
      } else {
        binding.hasNextPageActiveList = false;
      }
    } else {
      if (res.equipmentList.length == AppConst.limit) {
        binding.hasNextPageArchievedPage = true;
      } else {
        binding.hasNextPageArchievedPage = false;
      }
    }
  }

  void selectOperator({HRAssignModel? person, PositionModel? position}) {
    binding.searchController.clear();
    clearData();
    if (person != null) {
      binding.selectedPerson.value = person;
      binding.selectedPosition.value = null;
    }
    if (position != null) {
      binding.selectedPerson.value = null;
      binding.selectedPosition.value = position;
    }
    binding.isSearchByPersonName.value = false;
    binding.isSearchByPosition.value = false;
    binding.searchOperatorController.clear();
    binding.equipments.clear();
    binding.activePage = 1;
    binding.archivedPage = 1;
    firstTimeSearch = true;
    onFirstSearch();
    Get.back();
  }

  Future<bool> loadMoreByKeyWord() async {
    try {
      var res = await handlingSearch();
      hasNextPage(res: res);
      return res.equipmentList.length == AppConst.limit;
    } catch (e) {
      return false;
    }
  }

  Future<bool> loadMoreActive() async {
    binding.activePage++;
    try {
      var res = await handlingSearch();
      hasNextPage(res: res);
      binding.resultFoundActive.value = res.total?.toString();
      binding.activeEquipments.addAll(res.equipmentList);
      return res.equipmentList.length == AppConst.limit;
    } catch (e) {
      return false;
    }
  }

  Future<bool> loadMoreArchieved() async {
    binding.archivedPage++;
    try {
      var res = await handlingSearch();
      hasNextPage(res: res);
      binding.resultFoundArchieved.value = res.total?.toString();
      binding.archievedEquipments.addAll(res.equipmentList);
      return res.equipmentList.length == AppConst.limit;
    } catch (e) {
      return false;
    }
  }
}
