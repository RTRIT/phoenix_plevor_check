import 'dart:convert';

class IntervalModel {
  final String? id;
  final String? value;

  IntervalModel({
    this.id,
    this.value,
  });

  factory IntervalModel.fromJson(String str) => IntervalModel.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory IntervalModel.fromMap(Map<String, dynamic> json) => IntervalModel(
        id: json["id"],
        value: json["value"],
      );

  Map<String, dynamic> toMap() => {
        "id": id,
        "value": value,
      };
}
