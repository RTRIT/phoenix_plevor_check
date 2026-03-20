import 'dart:convert';

class PhotoModel {
  final String? name;
  final String? url;

  PhotoModel({
    this.name,
    this.url,
  });

  factory PhotoModel.fromJson(String str) =>
      PhotoModel.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory PhotoModel.fromMap(Map<String, dynamic> json) => PhotoModel(
        name: json["name"],
        url: json["url"],
      );

  Map<String, dynamic> toMap() => {
        "name": name,
        "url": url,
      };
}
