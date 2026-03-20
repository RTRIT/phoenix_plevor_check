import 'package:get/get.dart';
import 'package:phoenix_plevor_check/data/repository/auth_repository_impl.dart';
import 'package:phoenix_plevor_check/domain/auth_repository.dart';
import 'package:phoenix_plevor_check/domain/equipment_repository.dart';
import 'package:phoenix_plevor_check/data/repository/equipment_repository_impl.dart';
import 'package:phoenix_plevor_check/model/overview_model.dart';

import 'home_controller.dart';

class HomeBinding extends Bindings {
  Rx<OverviewModel> overview = OverviewModel().obs;

  @override
  void dependencies() {
    Get.lazyPut<EquipmentRepository>(() => EquipmentRepositoryImpl());
    Get.lazyPut<AuthRepository>(() => AuthRepositoryImpl());
    Get.lazyPut(() => HomeController(Get.find(), Get.find()));
  }
}
