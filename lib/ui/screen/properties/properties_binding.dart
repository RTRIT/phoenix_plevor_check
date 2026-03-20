import 'package:get/get.dart';
import 'package:phoenix_plevor_check/data/repository/translation_repository_impl.dart';
import 'package:phoenix_plevor_check/domain/translation_repository.dart';

import 'properties_controller.dart';

class PropertiesBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<TranslationRepository>(() => TranslationRepositoryImpl());
    Get.lazyPut(() => PropertiesController(Get.find()));
  }
}
