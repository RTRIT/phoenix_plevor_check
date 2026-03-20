// To parse this JSON data, do
//
//     final equipmentItem = equipmentItemFromMap(jsonString);

import 'dart:convert';

import 'package:phoenix_plevor_check/utils/enum/equipment_status.dart';

List<EquipmentModel> equipmentItemFromMap(String str) =>
    List<EquipmentModel>.from(json.decode(str).map((x) => EquipmentModel.fromMap(x)));

String equipmentItemToMap(List<EquipmentModel> data) => json.encode(List<dynamic>.from(data.map((x) => x.toMap())));

class EquipmentModel {
  final String? id;
  final String? name;
  final String? code;
  final String? eqStatus;
  final String? archived;
  final String? photo;
  final String? status;
  final String? equipmentItemOperator;
  final String? location;

  EquipmentModel({
    this.id,
    this.name,
    this.code,
    this.eqStatus,
    this.archived,
    this.photo,
    this.status,
    this.equipmentItemOperator,
    this.location,
  });

  factory EquipmentModel.fromMap(Map<String, dynamic> json) => EquipmentModel(
        id: json["id"],
        name: json["name"],
        code: json["code"],
        eqStatus: json["eq_status"],
        archived: json["archived"],
        photo: json["photo"],
        status: json["status"],
        equipmentItemOperator: json["operator"],
        location: json["location"],
      );

  Map<String, dynamic> toMap() => {
        "id": id,
        "name": name,
        "code": code,
        "eq_status": eqStatus,
        "archived": archived,
        "photo": photo,
        "status": status,
        "operator": equipmentItemOperator,
        "location": location,
      };

  EquipmentStatus get equipmentStatus => equipmentStatusFromName(status ?? '');
  
}
