// To parse this JSON data, do
//
//     final userModel = userModelFromMap(jsonString);

import 'dart:convert';
import 'dart:ui';

UserModel userModelFromMap(String str) => UserModel.fromMap(json.decode(str));

String userModelToMap(UserModel data) => json.encode(data.toMap());

class UserModel {
  final String? username;
  final String? refreshToken;
  final String? token;
  final String? id;
  final EquipmentPermission? equipmentPermission;
  String? language;
  final List<AvailableLanguage>? availableLanguages;
  final String? documentation;

  UserModel({
    this.username,
    this.refreshToken,
    this.token,
    this.id,
    this.equipmentPermission,
    this.language,
    this.availableLanguages,
    this.documentation,
  });

  factory UserModel.fromMap(Map<String, dynamic> json) => UserModel(
    refreshToken: json["refreshToken"],
    token: json["token"],
    id: json["id"],
    username: json["username"],
    equipmentPermission: json["equipmentPermission"] == null ? null : EquipmentPermission.fromMap(json["equipmentPermission"]),
    language: json["language"],
    availableLanguages: json["availableLanguages"] == null ? [] : List<AvailableLanguage>.from(json["availableLanguages"]!.map((x) => AvailableLanguage.fromMap(x))),
    documentation: json["documentation"],
  );

  Map<String, dynamic> toMap() => {
    "refreshToken": refreshToken,
    "token": token,
    "id": id,
    "username": username,
    "equipmentPermission": equipmentPermission?.toMap(),
    "language": language,
    "availableLanguages": availableLanguages == null ? [] : List<dynamic>.from(availableLanguages!.map((x) => x.toMap())),
    "documentation": documentation,
  };

  AvailableLanguage getLanguage() {
    try {
      return availableLanguages!.firstWhere((element) => element.language == language);
    } catch (e) {
      return AvailableLanguage(
        name: 'English',
        languageCode: 'en',
        countryCode: 'US',
        language: 'English',
      );
    }
  }
}

class EquipmentPermission {
  final bool? c;
  final bool? r;
  final bool? u;
  final bool? d;

  EquipmentPermission({
    this.c,
    this.r,
    this.u,
    this.d,
  });

  factory EquipmentPermission.fromMap(Map<String, dynamic> json) => EquipmentPermission(
    c: json["C"] == '1',
    r: json["R"] == '1',
    u: json["U"] == '1',
    d: json["D"] == '1',
  );

  Map<String, dynamic> toMap() => {
    "C": c,
    "R": r,
    "U": u,
    "D": d,
  };
}

class AvailableLanguage {
  final String? name;
  final String? languageCode;
  final String? countryCode;
  final String? language;

  AvailableLanguage({
    this.name,
    this.languageCode,
    this.countryCode,
    this.language,
  });

  factory AvailableLanguage.fromMap(Map<String, dynamic> json) => AvailableLanguage(
    name: json["name"],
    languageCode: json["languageCode"],
    countryCode: json["countryCode"],
    language: json["language"],
  );

  Map<String, dynamic> toMap() => {
    "name": name,
    "languageCode": languageCode,
    "countryCode": countryCode,
    "language": language,
  };

  Locale getLocale() {
    return Locale(languageCode ?? 'en', countryCode ?? 'US');
  }
}
