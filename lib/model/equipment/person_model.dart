// To parse this JSON data, do
//
//     final personModel = personModelFromMap(jsonString);

import 'dart:convert';

List<PersonModel> personModelFromMap(String str) => List<PersonModel>.from(json.decode(str).map((x) => PersonModel.fromMap(x)));

String personModelToMap(List<PersonModel> data) => json.encode(List<dynamic>.from(data.map((x) => x.toMap())));

class PersonModel {
  final String? id;
  final String? firstName;
  final String? lastName;

  PersonModel({
    this.id,
    this.firstName,
    this.lastName,
  });

  factory PersonModel.fromMap(Map<String, dynamic> json) => PersonModel(
    id: json["id"],
    firstName: json["firstName"],
    lastName: json["lastName"],
  );

  Map<String, dynamic> toMap() => {
    "id": id,
    "firstName": firstName,
    "lastName": lastName,
  };

  String getFullName() {
    if (firstName == null || firstName == ''){
      return lastName ?? '';
    }
    if (lastName == null || lastName == ''){
      return firstName ?? '';
    }
    return '$firstName, $lastName';
  }
}
