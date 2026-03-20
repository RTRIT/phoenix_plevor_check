// To parse this JSON data, do
//
//     final personModel = personModelFromMap(jsonString);

import 'dart:convert';

List<HRAssignModel> personModelFromMap(String str) => List<HRAssignModel>.from(json.decode(str).map((x) => HRAssignModel.fromMap(x)));

String personModelToMap(List<HRAssignModel> data) => json.encode(List<dynamic>.from(data.map((x) => x.toMap())));

class HRAssignModel {
  final String? id;
  final String? name;

  HRAssignModel({
    this.id,
    this.name,
  });

  factory HRAssignModel.fromMap(Map<String, dynamic> json) => HRAssignModel(
    id: json["id"],
    name: json["name"],
  );

  Map<String, dynamic> toMap() => {
    "id": id,
    "name": name,
  };
}
