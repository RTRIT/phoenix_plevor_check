import 'dart:convert';

class OperatorModel {
  final String? type;
  final String? id;
  final String? name;

  OperatorModel({
    this.type,
    this.id,
    this.name,
  });

  factory OperatorModel.fromJson(String str) =>
      OperatorModel.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory OperatorModel.fromMap(Map<String, dynamic> json) => OperatorModel(
        type: json["type"],
        id: json["id"],
        name: json["name"],
      );

  Map<String, dynamic> toMap() => {
        "type": type,
        "id": id,
        "name": name,
      };
}
