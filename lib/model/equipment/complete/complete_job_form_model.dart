import 'dart:convert';

import 'package:phoenix_plevor_check/model/equipment/complete/form_model.dart';

class CompleteJobFormModel {
  final String? title;
  final String? formName;
  final List<FormModel>? form;

  CompleteJobFormModel({
    this.title,
    this.formName,
    this.form,
  });

  factory CompleteJobFormModel.fromJson(String str) =>
      CompleteJobFormModel.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory CompleteJobFormModel.fromMap(Map<String, dynamic> json) =>
      CompleteJobFormModel(
        title: json["title"],
        formName: json["formName"],
        form: json["form"] == null
            ? []
            : List<FormModel>.from(
                json["form"]!.map((x) => FormModel.fromMap(x))),
      );

  Map<String, dynamic> toMap() => {
        "title": title,
        "formName": formName,
        "form":
            form == null ? [] : List<dynamic>.from(form!.map((x) => x.toMap())),
      };

  List formOnly(){
    return List<dynamic>.from(form!.map((x) => x.toMap()));
  }

  String toRequest() {
    return jsonEncode(json.encode(formOnly()));
  }


}