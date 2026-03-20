import 'package:get/get.dart';
import 'package:phoenix_plevor_check/data/repository/equipment_repository_impl.dart';
import 'package:phoenix_plevor_check/domain/equipment_repository.dart';
import 'package:phoenix_plevor_check/model/equipment_model.dart';
import 'package:phoenix_plevor_check/utils/enum/equipment_status.dart';

import 'equipment_list_controller.dart';

class EquipmentListBinding extends Bindings {
  Rx<EquipmentStatus> status = Rx(EquipmentStatus.none);
  RxList<EquipmentModel> equipments = RxList([]);

  int total = 0;

  bool hasNextPage = true;
  int page = 1;

  @override
  void dependencies() {
    Get.lazyPut<EquipmentRepository>(() => EquipmentRepositoryImpl());
    Get.lazyPut(() => EquipmentListController(Get.find()));
  }
}
