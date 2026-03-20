// To parse this JSON data, do
//
//     final documentModel = documentModelFromMap(jsonString);

import 'dart:convert';

import 'package:phoenix_plevor_check/model/equipment/document_value_model.dart';

DocumentModel documentModelFromMap(String str) =>
    DocumentModel.fromMap(json.decode(str));

String documentModelToMap(DocumentModel data) => json.encode(data.toMap());

class DocumentModel {
  final String? name;
  final String? title;
  final List<DocumentValueModel>? value;

  DocumentModel({
    this.name,
    this.title,
    this.value,
  });

  DocumentModel copyWith({
    String? name,
    String? title,
    List<DocumentValueModel>? value,
  }) =>
      DocumentModel(
        name: name ?? this.name,
        title: title ?? this.title,
        value: value ?? this.value,
      );

  factory DocumentModel.fromMap(Map<String, dynamic> json) => DocumentModel(
        name: json["name"],
        title: json["title"],
        value: json["value"] == null
            ? []
            : List<DocumentValueModel>.from(
                json["value"]!.map((x) => DocumentValueModel.fromMap(x))),
      );

  Map<String, dynamic> toMap() => {
        "name": name,
        "title": title,
        "value": value == null
            ? []
            : List<dynamic>.from(value!.map((x) => x.toMap())),
      };
}
