import 'dart:convert';

class ManufacturerModel {
  final String? id;
  final String? name;

  ManufacturerModel({
    this.id,
    this.name,
  });

  factory ManufacturerModel.fromJson(String str) =>
      ManufacturerModel.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory ManufacturerModel.fromMap(Map<String, dynamic> json) =>
      ManufacturerModel(
        id: json["id"],
        name: json["name"],
      );

  Map<String, dynamic> toMap() => {
        "id": id,
        "name": name,
      };
}
