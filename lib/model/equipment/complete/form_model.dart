import 'dart:convert';

import 'package:flutter/material.dart' show TextEditingController;
import 'package:get/get.dart';
import 'package:phoenix_plevor_check/model/equipment/complete/form_value.dart';
import 'package:phoenix_plevor_check/utils/extension/datetime_extension.dart';
import 'package:phoenix_plevor_check/utils/extension/string_extension.dart';

class FormModel {
  final String? name;
  final String? id;
  final String? title;
  final FormType? formType;
  final String? type;
  List<FormValue>? value;
  List<int>? selected;
  List<String>? selectedResponse;
  TextEditingController? controller;
  final bool? required;

  FormModel({
    this.name,
    this.id,
    this.formType,
    this.title,
    this.value,
    this.type,
    this.selected,
    this.selectedResponse,
    this.controller,
    this.required,
  });

  factory FormModel.fromJson(String str) => FormModel.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory FormModel.fromMap(Map<String, dynamic> json) =>
      FormModel(
        name: json["name"],
        id: json["id"],
        formType: json["type"] == null ? null : formTypeValues.map[json["type"]],
        title: json["title"],
        type: json["type"],
        value: json["value"] == null ? [] : List<FormValue>.from(json["value"]!.map((x) => FormValue.fromMap(x))),
        selectedResponse: json["selected"] == null ? [] : List<String>.from(json["selected"].map((x) => x)),
        required: json["required"]?.toString() == '1' ? true : (json["required"]?.toString() == '0' ? false : null),
      );

  Map<String, dynamic> toMap() =>
      {
        "name": name,
        "id": id,
        "type": type,
        "value": value == null ? [] : List<dynamic>.from(value!.map((x) => x.toMap())),
        "selected": selected == null ? [] : List<int>.from(selected!.map((x) => x)),
      };

  Map<String, dynamic> toMapForAdding() {
    if (formType?.isTextEditing() == true) {
      return {
        "name": name,
        "type": type,
        "title": title,
        "value": value == null ? [] : List<dynamic>.from(value!.map((x) => x.toMap())),
        "selected": controller?.text.isEmpty == false ? [controller?.text] : [],
        "required": required == true ? 1 : 0,
      }.replaceNullWithEmptyString();
    } else if (name == 'status') {
      return {
        "name": name,
        "type": type,
        "title": title,
        "value": value == null ? [] : List<dynamic>.from(value!.map((x) => x.toStatusMap())),
        "selected": selectedResponse == null ? [] : List<String>.from(selectedResponse!.map((x) => x)),
        "required": required == true ? 1 : 0,
      }.replaceNullWithEmptyString();
    } else {
      return {
        "name": name,
        "type": type,
        "title": title,
        "value": value == null ? [] : List<dynamic>.from(value!.map((x) => x.toMap())),
        "selected": selectedResponse == null ? [] : List<String>.from(selectedResponse!.map((x) => x)),
        "required": required == true ? 1 : 0,
      }.replaceNullWithEmptyString();
    }
  }

  String? _stringDisplayValue;

  String? get displayValue {
    if (_stringDisplayValue != null) {
      return _stringDisplayValue;
    } else {
      if (formType == FormType.single) {
        if (selectedResponse != null && selectedResponse!.isNotEmpty) {
          var foundItem = value!.firstWhereOrNull((element) => element.id == selectedResponse!.first);
          return foundItem?.value;
        }
      } else if (formType == FormType.multiple) {
        if (selectedResponse != null && selectedResponse!.isNotEmpty) {
          var foundItems = value!.where((element) => selectedResponse!.contains(element.id));
          return foundItems.map((e) => e.value).join(', ');
        }
      } else if (formType == FormType.text || formType == FormType.largetext || formType == FormType.comment) {
        return value?.first.value;
      } else if (formType == FormType.calendar) {
        if (selectedResponse != null && selectedResponse!.isNotEmpty) {
          return selectedResponse!.first.parseToDate()?.toFormatString();
        }
      }
      return null;
    }
  }

  set displayValue(String? value) {
    _stringDisplayValue = value;
  }

  //copy with
  FormModel copyWith({
    String? name,
    String? id,
    FormType? formType,
    String? title,
    String? type,
    List<FormValue>? value,
    List<int>? selected,
    List<String>? selectedResponse,
    TextEditingController? controller,
    bool? required,
  }) {
    return FormModel(
      name: name ?? this.name,
      id: id ?? this.id,
      formType: formType ?? this.formType,
      title: title ?? this.title,
      type: type ?? this.type,
      value: value ?? this.value,
      selected: selected ?? this.selected,
      selectedResponse: selectedResponse ?? this.selectedResponse,
      controller: controller ?? this.controller,
      required: required ?? this.required,
    );
  }
}

mixin formTypeValues {
  static const Map<String, FormType> map = {
    "text": FormType.text,
    "single": FormType.single,
    "multiple": FormType.multiple,
    "comment": FormType.comment,
    "photo": FormType.photo,
    "largetext": FormType.largetext,
    "calendar": FormType.calendar,
    "property": FormType.property,
  };

  static const Map<FormType, String> mapReverse = {
    FormType.text: "text",
    FormType.single: "single",
    FormType.multiple: "multiple",
    FormType.comment: "comment",
    FormType.photo: "photo",
    FormType.largetext: "largetext",
    FormType.calendar: "calendar",
    FormType.property: "property",
  };
}

enum FormType {
  text,
  single,
  multiple,
  comment,
  photo,
  largetext,
  calendar,
  property,
}

extension FormTypeExtension on FormType {
  bool isTextEditing() => this == FormType.text || this == FormType.largetext || this == FormType.comment;
}

extension on Map<String, dynamic> {
  Map<String, dynamic> replaceNullWithEmptyString() {
    return map((key, value) {
      if (value == null) {
        return MapEntry(key, '');
      }
      return MapEntry(key, value);
    });
  }
}
