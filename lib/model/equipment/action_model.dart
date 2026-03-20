import 'dart:convert';

class ActionModel {
  final String? name;
  final String? title;
  final String? id;
  final String? warning;

  ActionModel({
    this.name,
    this.title,
    this.id,
    this.warning,
  });

  factory ActionModel.fromJson(String str) =>
      ActionModel.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory ActionModel.fromMap(Map<String, dynamic> json) => ActionModel(
        name: json["name"],
        title: json["title"],
        id: json["id"],
        warning: json["warning"],
      );

  Map<String, dynamic> toMap() => {
        "name": name,
        "title": title,
        "id": id,
        "warning": warning,
      };
}
