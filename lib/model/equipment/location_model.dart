// To parse this JSON data, do
//
//     final locationModel = locationModelFromMap(jsonString);

import 'dart:convert';

import 'package:flutter_screenutil/flutter_screenutil.dart';

List<LocationModel> locationModelFromMap(String str) => List<LocationModel>.from(json.decode(str).map((x) => LocationModel.fromMap(x)));

String locationModelToMap(List<LocationModel> data) => json.encode(List<dynamic>.from(data.map((x) => x.toMap())));

class LocationModel {
  final String? id;
  final String? level;
  final String? title;
  final String? code;
  final String? count;

  LocationModel({
    this.id,
    this.level,
    this.title,
    this.code,
    this.count,
  });

  factory LocationModel.fromMap(Map<String, dynamic> json) => LocationModel(
    id: json["id"],
    level: json["level"],
    title: json["title"],
    code: json["code"],
    count: json["count"],
  );

  Map<String, dynamic> toMap() => {
    "id": id,
    "level": level,
    "title": title,
    "code": code,
    "count": count,
  };

  double get leftPadding {
    int level = int.parse(this.level ?? '0');
    return level * 20.w;
  }
}
