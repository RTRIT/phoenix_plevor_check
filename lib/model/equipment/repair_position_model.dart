import 'dart:convert';

class RepairPositionModel {
  final String? id;
  final String? title;

  RepairPositionModel({
    this.id,
    this.title,
  });

  factory RepairPositionModel.fromJson(String str) =>
      RepairPositionModel.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory RepairPositionModel.fromMap(Map<String, dynamic> json) =>
      RepairPositionModel(
        id: json["id"],
        title: json["title"],
      );

  Map<String, dynamic> toMap() => {
        "id": id,
        "title": title,
      };
}
