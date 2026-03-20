import 'package:get/get.dart';
import 'package:phoenix_plevor_check/model/equipment/complete/form_model.dart';
import 'package:phoenix_plevor_check/model/equipment/document_model.dart';

import 'editing_data_equipment_controller.dart';

class EditingDataEquipmentBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => EditingDataEquipmentController());
  }

  RxList<FormModel> forms = RxList<FormModel>([]);

  String equipmentId = '';
  Rxn<FormModel> photoValue = Rxn<FormModel>();
  bool isFromDetail = false;
  RxList<DocumentModel> documents = RxList<DocumentModel>([]);
}
