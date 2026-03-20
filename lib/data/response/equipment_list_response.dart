import 'package:phoenix_plevor_check/model/equipment_model.dart';
import 'package:phoenix_plevor_check/utils/extension/string_extension.dart';

class EquipmentListResponse {
  final List<EquipmentModel> equipmentList;
  final int? total;

  EquipmentListResponse({required this.equipmentList, this.total});

  factory EquipmentListResponse.fromMap(Map<String, dynamic> json) => EquipmentListResponse(
    equipmentList: List<EquipmentModel>.from(json["list"].map((x) => EquipmentModel.fromMap(x))),
    total: json["total"]?.toString().parseInt(),
  );
}