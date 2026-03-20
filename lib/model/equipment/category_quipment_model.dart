// To parse this JSON data, do
//
//     final categorEquipmentModel = categorEquipmentModelFromMap(jsonString);

import 'dart:convert';

List<CategoryEquipmentModel> categorEquipmentModelFromMap(String str) => List<CategoryEquipmentModel>.from(json.decode(str).map((x) => CategoryEquipmentModel.fromMap(x)));

String categorEquipmentModelToMap(List<CategoryEquipmentModel> data) => json.encode(List<dynamic>.from(data.map((x) => x.toMap())));

class CategoryEquipmentModel {
  final String? id;
  final String? name;
  final String? code;
  final String? level;

  CategoryEquipmentModel({
    this.id,
    this.name,
    this.code,
    this.level,
  });

  factory CategoryEquipmentModel.fromMap(Map<String, dynamic> json) => CategoryEquipmentModel(
    id: json["id"],
    name: json["name"],
    code: json["code"],
    level: json["level"],
  );

  Map<String, dynamic> toMap() => {
    "id": id,
    "name": name,
    "code": code,
    "level": level,
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CategoryEquipmentModel &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          name == other.name &&
          code == other.code &&
          level == other.level;

  @override
  int get hashCode => id.hashCode ^ name.hashCode ^ code.hashCode ^ level.hashCode;
}
