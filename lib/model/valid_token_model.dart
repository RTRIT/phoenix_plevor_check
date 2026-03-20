// To parse this JSON data, do
//
//     final validTokenModel = validTokenModelFromMap(jsonString);

import 'dart:convert';

ValidTokenModel validTokenModelFromMap(String str) => ValidTokenModel.fromMap(json.decode(str));

String validTokenModelToMap(ValidTokenModel data) => json.encode(data.toMap());

class ValidTokenModel {
  final String? token;
  final String? id;
  final Rights? eqRights;
  final Rights? hsRights;

  ValidTokenModel({
    this.token,
    this.id,
    this.eqRights,
    this.hsRights,
  });

  factory ValidTokenModel.fromMap(Map<String, dynamic> json) => ValidTokenModel(
    token: json["token"],
    id: json["id"],
    eqRights: json["eqRights"] == null ? null : Rights.fromMap(json["eqRights"]),
    hsRights: json["hsRights"] == null ? null : Rights.fromMap(json["hsRights"]),
  );

  Map<String, dynamic> toMap() => {
    "token": token,
    "id": id,
    "eqRights": eqRights?.toMap(),
    "hsRights": hsRights?.toMap(),
  };
}

class Rights {
  final int? c;
  final int? r;
  final int? u;
  final int? d;

  Rights({
    this.c,
    this.r,
    this.u,
    this.d,
  });

  factory Rights.fromMap(Map<String, dynamic> json) => Rights(
    c: json["C"],
    r: json["R"],
    u: json["U"],
    d: json["D"],
  );

  Map<String, dynamic> toMap() => {
    "C": c,
    "R": r,
    "U": u,
    "D": d,
  };
}
