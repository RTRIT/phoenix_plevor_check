import 'package:get/get.dart';
import 'package:phoenix_plevor_check/domain/equipment_repository.dart';
import 'package:phoenix_plevor_check/utils/enum/equipment_status.dart';
import 'package:phoenix_plevor_check/utils/loading/loading_utils.dart';

import 'equipment_list_binding.dart';

class EquipmentListController extends GetxController {
  EquipmentListController(this._repository);

  final EquipmentListBinding binding = EquipmentListBinding();
  final EquipmentRepository _repository;

  @override
  void onInit() {
    super.onInit();
    _getArguments();
    _getData();
  }

  void _getArguments() {
    binding.status.value = Get.arguments as EquipmentStatus;
  }

  Future<void> _getData() async {
    LoadingUtils.showLoading();
    try {
      var response = await _repository.getEquipmentList(
        status: binding.status.value,
        page: binding.page,
      );
      LoadingUtils.hideLoading();
      binding.equipments.value = response.equipmentList;
      binding.total = response.total ?? 0;
      _checkHasNextPage();
    } catch (e) {
      LoadingUtils.hideLoading();
      LoadingUtils.showError(e);
    }
  }

  Future<void> refreshData() async {
    try {
      var response = await _repository.getEquipmentList(
        status: binding.status.value,
        page: binding.page,
      );
      binding.equipments.value = response.equipmentList;
      binding.total = response.total ?? 0;
      _checkHasNextPage();
    } catch (e) {
      LoadingUtils.hideLoading();
      LoadingUtils.showError(e);
    }
  }

  Future<bool> loadMore() async {
    if (binding.hasNextPage) {
      binding.page++;
      try {
        var response = await _repository.getEquipmentList(
          status: binding.status.value,
          page: binding.page,
        );
        binding.total = response.total ?? 0;
        binding.equipments.addAll(response.equipmentList);
        _checkHasNextPage();
        return true;
      } catch (e) {
        return false;
      }
    } else {
      return false;
    }
  }

  void _checkHasNextPage() {
    binding.hasNextPage = binding.total != binding.equipments.length;
  }

  Future<void> reset() async {
    binding.page = 1;
    await refreshData();
  }
}
