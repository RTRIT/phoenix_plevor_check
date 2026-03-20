import 'dart:convert';

class JobAction {
  final String? name;
  final String? title;
  final String? eqId;
  final String? jobId;

  JobAction({
    this.name,
    this.title,
    this.eqId,
    this.jobId,
  });

  factory JobAction.fromJson(String str) => JobAction.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory JobAction.fromMap(Map<String, dynamic> json) => JobAction(
        name: json["name"],
        title: json["title"],
        eqId: json["eqId"],
        jobId: json["jobId"] == null ? '' : json["jobId"]?.toString(),
      );

  Map<String, dynamic> toMap() => {
        "name": name,
        "title": title,
        "eqId": eqId,
        "jobId": jobId,
      };
}
