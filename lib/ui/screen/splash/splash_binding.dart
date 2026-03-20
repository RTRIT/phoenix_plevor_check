import 'package:get/get.dart';
import 'package:phoenix_plevor_check/data/repository/auth_repository_impl.dart';
import 'package:phoenix_plevor_check/data/repository/translation_repository_impl.dart';
import 'package:phoenix_plevor_check/domain/auth_repository.dart';
import 'package:phoenix_plevor_check/domain/translation_repository.dart';

import 'splash_controller.dart';

class SplashBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AuthRepository>(() => AuthRepositoryImpl());
    Get.lazyPut<TranslationRepository>(() => TranslationRepositoryImpl());
    Get.lazyPut(() => SplashController(Get.find(), Get.find()));
  }
}
