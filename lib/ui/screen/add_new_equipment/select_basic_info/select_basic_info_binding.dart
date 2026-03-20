import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:phoenix_plevor_check/data/repository/equipment_repository_impl.dart';
import 'package:phoenix_plevor_check/domain/equipment_repository.dart';
import 'package:phoenix_plevor_check/model/equipment/complete/form_model.dart';
import 'package:phoenix_plevor_check/model/equipment/wizard_info_model.dart';

import 'select_basic_info_controller.dart';

class SelectBasicInfoBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<EquipmentRepository>(() => EquipmentRepositoryImpl());
    Get.lazyPut(() => SelectBasicInfoController(Get.find()));
  }

  Rxn<WizardInfo> wizard = Rxn<WizardInfo>();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController codeController = TextEditingController();
  Rxn<PhotoWizardModel> selectedPhoto = Rxn<PhotoWizardModel>();

  List<FormModel> forms = [];
  int? id;
}
