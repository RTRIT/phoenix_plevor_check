import 'dart:convert';

import 'package:phoenix_plevor_check/model/equipment/job_action_model.dart';

class JobModel {
  final String? photo;
  final String? name;
  final String? jobId;
  final String? jobType;
  final DateTime? duedate;
  final String? interval;
  final String? implementation;
  final String? status;
  final List<JobAction>? action;

  JobModel({
    this.photo,
    this.name,
    this.jobId,
    this.jobType,
    this.duedate,
    this.interval,
    this.implementation,
    this.status,
    this.action,
  });

  factory JobModel.fromJson(String str) => JobModel.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory JobModel.fromMap(Map<String, dynamic> json) => JobModel(
        photo: json["photo"],
        name: json["name"],
        jobId: json["jobId"] == null ? '' : json["jobId"]?.toString(),
        jobType: json["jobType"],
        duedate:
            json["duedate"] == null ? null : DateTime.tryParse(json["duedate"]),
        interval: json["interval"],
        status: json["status"],
        implementation: json["implementation"],
        action: json["action"] == null
            ? []
            : List<JobAction>.from(
                json["action"]!.map((x) => JobAction.fromMap(x))),
      );

  Map<String, dynamic> toMap() => {
        "photo": photo,
        "name": name,
        "jobId": jobId,
        "jobType": jobType,
        "duedate":
            "${duedate!.year.toString().padLeft(4, '0')}-${duedate!.month.toString().padLeft(2, '0')}-${duedate!.day.toString().padLeft(2, '0')}",
        "interval": interval,
        "status": status,
        "action": action == null
            ? []
            : List<dynamic>.from(action!.map((x) => x.toMap())),
      };
}
