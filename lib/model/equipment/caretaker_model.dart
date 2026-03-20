import 'dart:convert';

class CaretakerModel {
  final String? caretakerName;
  final String? type;

  CaretakerModel({
    this.caretakerName,
    this.type,
  });

  factory CaretakerModel.fromJson(String str) =>
      CaretakerModel.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory CaretakerModel.fromMap(Map<String, dynamic> json) => CaretakerModel(
        caretakerName: json["caretakerName"],
        type: json["type"],
      );

  Map<String, dynamic> toMap() => {
        "caretakerName": caretakerName,
        "type": type,
      };
}
