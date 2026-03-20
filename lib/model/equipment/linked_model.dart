import 'dart:convert';

class LinkedModel {
  final String? name;

  LinkedModel({
    this.name,
  });

  factory LinkedModel.fromJson(String str) =>
      LinkedModel.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory LinkedModel.fromMap(Map<String, dynamic> json) => LinkedModel(
        name: json["name"],
      );

  Map<String, dynamic> toMap() => {
        "name": name,
      };
}
