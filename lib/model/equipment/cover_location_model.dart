// To parse this JSON data, do
//
//     final coverLocation = coverLocationFromMap(jsonString);

import 'dart:convert';

List<CoverLocation> coverLocationFromMap(String str) => List<CoverLocation>.from(json.decode(str).map((x) => CoverLocation.fromMap(x)));

String coverLocationToMap(List<CoverLocation> data) => json.encode(List<dynamic>.from(data.map((x) => x.toMap())));

class CoverLocation {
  final String? id;
  final String? name;
  final String? code;
  final String? level;
  final String? count;

  CoverLocation({
    this.id,
    this.name,
    this.code,
    this.level,
    this.count,
  });

  factory CoverLocation.fromMap(Map<String, dynamic> json) => CoverLocation(
    id: json["id"],
    name: json["name"],
    code: json["code"],
    level: json["level"],
    count: json["count"],
  );

  Map<String, dynamic> toMap() => {
    "id": id,
    "name": name,
    "code": code,
    "level": level,
    "count": count,
  };
}
