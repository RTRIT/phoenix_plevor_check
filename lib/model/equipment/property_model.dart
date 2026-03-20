import 'dart:convert';

import 'package:phoenix_plevor_check/model/equipment/properties_detail_model.dart';

class PropertyModel {
  final String? name;
  final String? title;
  final List<PropertiesDetailModel>? value;

  PropertyModel({
    this.name,
    this.title,
    this.value,
  });

  factory PropertyModel.fromJson(String str) =>
      PropertyModel.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory PropertyModel.fromMap(Map<String, dynamic> json) => PropertyModel(
        name: json["name"],
        title: json["title"],
        value: json["value"] == null
            ? []
            : List<PropertiesDetailModel>.from(
                json["value"]!.map((x) => PropertiesDetailModel.fromMap(x))),
      );

  Map<String, dynamic> toMap() => {
        "name": name,
        "title": title,
        "value": value == null ? [] : List<dynamic>.from(value!.map((x) => x.toMap())),
      };
}
