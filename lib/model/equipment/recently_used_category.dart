// To parse this JSON data, do
//
//     final recentlyUsedCategory = recentlyUsedCategoryFromMap(jsonString);

import 'dart:convert';

List<RecentlyUsedCategory> recentlyUsedCategoryFromMap(String str) => List<RecentlyUsedCategory>.from(json.decode(str).map((x) => RecentlyUsedCategory.fromMap(x)));

String recentlyUsedCategoryToMap(List<RecentlyUsedCategory> data) => json.encode(List<dynamic>.from(data.map((x) => x.toMap())));

class RecentlyUsedCategory {
  final String? id;
  final String? title;
  final String? level;
  final String? code;

  RecentlyUsedCategory({
    this.id,
    this.title,
    this.level,
    this.code,
  });

  factory RecentlyUsedCategory.fromMap(Map<String, dynamic> json) => RecentlyUsedCategory(
    id: json["id"],
    title: json["title"],
    level: json["level"],
    code: json["code"],
  );

  Map<String, dynamic> toMap() => {
    "id": id,
    "title": title,
    "level": level,
    "code": code,
  };
}
