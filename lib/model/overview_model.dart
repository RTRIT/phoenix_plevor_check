// To parse this JSON data, do
//
//     final overviewModel = overviewModelFromMap(jsonString);

import 'dart:convert';

OverviewModel overviewModelFromMap(String str) =>
    OverviewModel.fromMap(json.decode(str));

String overviewModelToMap(OverviewModel data) => json.encode(data.toMap());

class OverviewModel {
  final String? overdue;
  final String? warning;
  final String? ok;

  OverviewModel({
    this.overdue = '',
    this.warning = '',
    this.ok = '',
  });

  factory OverviewModel.fromMap(Map<String, dynamic> json) => OverviewModel(
        overdue: json["overdue"] == null ? '': json["overdue"]?.toString(),
        warning: json["warning"] == null ? '': json["warning"]?.toString(),
        ok: json["ok"] == null ? '': json["ok"]?.toString(),
      );

  Map<String, dynamic> toMap() => {
        "overdue": overdue,
        "warning": warning,
        "ok": ok,
      };
}
