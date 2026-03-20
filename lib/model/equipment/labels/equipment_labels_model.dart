// To parse this JSON data, do
//
//     final equipmentLabelsModel = equipmentLabelsModelFromMap(jsonString);

import 'dart:convert';

EquipmentLabelsModel equipmentLabelsModelFromMap(String str) => EquipmentLabelsModel.fromMap(json.decode(str));

String equipmentLabelsModelToMap(EquipmentLabelsModel data) => json.encode(data.toMap());

class EquipmentLabelsModel {
  final String? name;
  final String? type;
  final String? serialNumber;
  final String? code;
  final String? code2;
  final String? description;
  final String? rfid;
  final String? yearConstr;
  final String? location;
  final String? operator;
  final String? linkedIo;
  final String? linkedEquipment;
  final String? caretaker;
  final String? manufacturer;
  final String? category;

  EquipmentLabelsModel({
    this.name,
    this.type,
    this.serialNumber,
    this.code,
    this.code2,
    this.description,
    this.rfid,
    this.yearConstr,
    this.location,
    this.operator,
    this.linkedIo,
    this.linkedEquipment,
    this.caretaker,
    this.manufacturer,
    this.category,
  });

  factory EquipmentLabelsModel.fromMap(Map<String, dynamic> json) => EquipmentLabelsModel(
    name: json["name"],
    type: json["type"],
    serialNumber: json["serialNumber"],
    code: json["code"],
    code2: json["code2"],
    description: json["description"],
    rfid: json["rfid"],
    yearConstr: json["yearConstr"],
    location: json["location"],
    operator: json["operator"],
    linkedIo: json["linkedIO"],
    linkedEquipment: json["linkedEquipment"],
    caretaker: json["caretaker"],
    manufacturer: json["manufacturer"],
    category: json["category"],
  );

  Map<String, dynamic> toMap() => {
    "name": name,
    "type": type,
    "serialNumber": serialNumber,
    "code": code,
    "code2": code2,
    "description": description,
    "rfid": rfid,
    "yearConstr": yearConstr,
    "location": location,
    "operator": operator,
    "linkedIO": linkedIo,
    "linkedEquipment": linkedEquipment,
    "caretaker": caretaker,
    "manufacturer": manufacturer,
    "category": category,
  };
}
