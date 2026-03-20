import 'package:get/get.dart';
import 'package:phoenix_plevor_check/data/repository/equipment_repository_impl.dart';
import 'package:phoenix_plevor_check/domain/equipment_repository.dart';
import 'package:phoenix_plevor_check/model/equipment/category_quipment_model.dart';

import 'select_category_controller.dart';

class SelectCategoryBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<EquipmentRepository>(() => EquipmentRepositoryImpl());
    Get.lazyPut(() => SelectCategoryController(Get.find()));
  }

  RxList<CategoryEquipmentModel> categories = RxList<CategoryEquipmentModel>();
  RxList<CategoryEquipmentModel> displayCategories = RxList<CategoryEquipmentModel>();
  CategoryEquipmentModel? selectedCategory;
}
