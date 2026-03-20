// To parse this JSON data, do
//
//     final wizardInfo = wizardInfoFromMap(jsonString);

import 'dart:convert';

WizardInfo wizardInfoFromMap(String str) => WizardInfo.fromMap(json.decode(str));

String wizardInfoToMap(WizardInfo data) => json.encode(data.toMap());

class WizardInfo {
  final String? idCategory;
  final String? name;
  final String? code;
  final List<PhotoWizardModel>? photos;
  final List<PositionWizard>? position;

  WizardInfo({
    this.idCategory,
    this.name,
    this.code,
    this.photos,
    this.position,
  });

  factory WizardInfo.fromMap(Map<String, dynamic> json) => WizardInfo(
    idCategory: json["id_category"],
    name: json["name"],
    code: json["code"],
    photos: json["photos"] == null ? [] : List<PhotoWizardModel>.from(json["photos"]!.map((x) => PhotoWizardModel.fromMap(x))),
    position: json["position"] == null ? [] : List<PositionWizard>.from(json["position"]!.map((x) => PositionWizard.fromMap(x))),
  );

  Map<String, dynamic> toMap() => {
    "id_category": idCategory,
    "name": name,
    "code": code,
    "photos": photos == null ? [] : List<dynamic>.from(photos!.map((x) => x)),
    "position": position == null ? [] : List<dynamic>.from(position!.map((x) => x.toMap())),
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is WizardInfo &&
          runtimeType == other.runtimeType &&
          idCategory == other.idCategory &&
          name == other.name &&
          code == other.code &&
          photos == other.photos &&
          position == other.position;

  @override
  int get hashCode => idCategory.hashCode ^ name.hashCode ^ code.hashCode ^ photos.hashCode ^ position.hashCode;
}

class PositionWizard {
  final int? id;
  final String? position;

  PositionWizard({
    this.id,
    this.position,
  });

  factory PositionWizard.fromMap(Map<String, dynamic> json) => PositionWizard(
    id: json["id"],
    position: json["position"],
  );

  Map<String, dynamic> toMap() => {
    "id": id,
    "position": position,
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PositionWizard && runtimeType == other.runtimeType && id == other.id && position == other.position;

  @override
  int get hashCode => id.hashCode ^ position.hashCode;
}

class PhotoWizardModel {
  final String? id;
  final String? url;

  PhotoWizardModel({
    this.id,
    this.url,
  });

  factory PhotoWizardModel.fromMap(Map<String, dynamic> json) => PhotoWizardModel(
    id: json["id"],
    url: json["url"],
  );

  Map<String, dynamic> toMap() => {
    "id": id,
    "url": url,
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PhotoWizardModel && runtimeType == other.runtimeType && id == other.id && url == other.url;

  @override
  int get hashCode => id.hashCode ^ url.hashCode;
}
