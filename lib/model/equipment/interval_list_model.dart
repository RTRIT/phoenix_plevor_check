import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:phoenix_plevor_check/model/equipment/interval_model.dart';

class IntervalList {
  final List<IntervalModel>? intervalNumber;
  final List<IntervalModel>? intervalTime;

  IntervalList({
    this.intervalNumber,
    this.intervalTime,
  });

  factory IntervalList.fromJson(String str) =>
      IntervalList.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory IntervalList.fromMap(Map<String, dynamic> json) => IntervalList(
        intervalNumber: json["intervalNumber"] == null
            ? []
            : List<IntervalModel>.from(
                json["intervalNumber"]!.map((x) => IntervalModel.fromMap(x))),
        intervalTime: json["intervalTime"] == null
            ? []
            : List<IntervalModel>.from(
                json["intervalTime"]!.map((x) => IntervalModel.fromMap(x))),
      );

  Map<String, dynamic> toMap() => {
        "intervalNumber": intervalNumber == null
            ? []
            : List<dynamic>.from(intervalNumber!.map((x) => x.toMap())),
        "intervalTime": intervalTime == null
            ? []
            : List<dynamic>.from(intervalTime!.map((x) => x.toMap())),
      };
}

extension IntervalListExtension on List<IntervalModel> {
  List<DropdownMenuItem<IntervalModel>> toDropdownMenuItemList() {
    return map((e) {
      return DropdownMenuItem<IntervalModel>(
        value: e,
        child: Text(e.value ?? ''),
      );
    }).toList();
  }
}