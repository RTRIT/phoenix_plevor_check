// To parse this JSON data, do
//
//     final propertiesDetailModel = propertiesDetailModelFromMap(jsonString);

import 'dart:convert';

import 'package:get/get.dart';

PropertiesDetailModel propertiesDetailModelFromMap(String str) => PropertiesDetailModel.fromMap(json.decode(str));

String propertiesDetailModelToMap(PropertiesDetailModel data) => json.encode(data.toMap());

class PropertiesDetailModel {
  final String? id;
  final String? name;
  final String? type;
  final List<PropValue>? propvalue;
  final List<String>? selected;

  PropertiesDetailModel({
    this.id,
    this.name,
    this.type,
    this.propvalue,
    this.selected,
  });

  factory PropertiesDetailModel.fromMap(Map<String, dynamic> json) => PropertiesDetailModel(
        id: json["id"],
        name: json["name"],
        type: json["type"],
        propvalue:
            json["propvalue"] == null ? [] : List<PropValue>.from(json["propvalue"]!.map((x) => PropValue.fromMap(x))),
        selected: json["selected"] == null ? [] : List<String>.from(json["selected"]!.map((x) => x)),
      );

  Map<String, dynamic> toMap() => {
        "id": id,
        "name": name,
        "type": type,
        "propvalue": propvalue == null ? [] : List<dynamic>.from(propvalue!.map((x) => x.toMap())),
        "selected": selected == null ? [] : List<dynamic>.from(selected!.map((x) => x)),
      };
}

class PropValue {
  final String? id;
  final String? value;

  PropValue({
    this.id,
    this.value,
  });

  factory PropValue.fromMap(Map<String, dynamic> json) => PropValue(
        id: json["id"],
        value: json["value"],
      );

  Map<String, dynamic> toMap() => {
        "id": id,
        "value": value,
      };
}

extension PropertiesExtension on PropertiesDetailModel {
  String getTextDisplay() {
    if (selected == null || selected!.isEmpty) return '...';

    switch (type) {
      case "text":
        return selected?.join(", ") ?? '...';
      case "single":
        return propvalue?.firstWhereOrNull((element) => element.id == selected?.first)?.value ?? '...';
      case "multiple":
        List<String> list = [];
        selected?.forEach((element) {
          var foundItem = propvalue?.firstWhereOrNull((e) => e.id == element);
          if (foundItem != null) {
            list.add(foundItem.value!);
          }
        });
        return list.join(", ");
      case "date":
        return selected?[0] ?? '...';
      case "numeric":
        return selected?[0] ?? '...';
      default:
        return selected?.join(", ") ?? '...';
    }
  }
}
