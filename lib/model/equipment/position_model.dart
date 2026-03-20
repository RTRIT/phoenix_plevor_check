// To parse this JSON data, do
//
//     final personModel = personModelFromMap(jsonString);

import 'dart:convert';

import 'package:flutter_screenutil/flutter_screenutil.dart';

List<PositionModel> positionTreeFromMap(String str) => List<PositionModel>.from(json.decode(str).map((x) => PositionModel.fromMap(x)));

class PositionModel {
  final String? id;
  final String? level;
  final String? title;

  PositionModel({
    this.id,
    this.level,
    this.title,
  });

  factory PositionModel.fromMap(Map<String, dynamic> json) => PositionModel(
    id: json["id"],
    level: json["level"],
    title: json["title"],
  );

  Map<String, dynamic> toMap() => {
    "id": id,
    "level": level,
    "title": title,
  };

  double getLeftPadding() {
    switch (level) {
      case '0':
        return 0;
      case '1':
        return 20.w;
      case '2':
        return 40.w;
      default:
        return 0;
    }
  }

  String getDisplayName(){
    return 'Lv$level - $title';
  }
}
