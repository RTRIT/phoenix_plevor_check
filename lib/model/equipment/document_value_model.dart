import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

class DocumentValueModel {
  final String? id;
  final String? name;
  final String? url;
  final String? typeFile;
  final String? version;
  final DateTime? issueDate;
  final String? visibility;

  DocumentValueModel({
    this.id,
    this.name,
    this.url,
    this.typeFile,
    this.version,
    this.issueDate,
    this.visibility,
  });

  DocumentValueModel copyWith({
    String? id,
    String? name,
    String? url,
    String? typeFile,
    String? version,
    DateTime? issueDate,
    String? visibility,
  }) =>
      DocumentValueModel(
        id: id ?? this.id,
        name: name ?? this.name,
        url: url ?? this.url,
        typeFile: typeFile ?? this.typeFile,
        version: version ?? this.version,
        issueDate: issueDate ?? this.issueDate,
        visibility: visibility ?? this.visibility,
      );

  factory DocumentValueModel.fromMap(Map<String, dynamic> json) =>
      DocumentValueModel(
        id: json["id"],
        name: json["name"],
        url: json["url"],
        typeFile: json["typeFile"],
        version: json["version"],
        issueDate: json["issueDate"] == null
            ? null
            : DateTime.tryParse(json["issueDate"]),
        visibility: json["visibility"],
      );

  Map<String, dynamic> toMap() => {
        "id": id,
        "name": name,
        "url": url,
        "typeFile": typeFile,
        "version": version,
        "issueDate":
            "${issueDate!.year.toString().padLeft(4, '0')}-${issueDate!.month.toString().padLeft(2, '0')}-${issueDate!.day.toString().padLeft(2, '0')}",
        "visibility": visibility,
      };

  Icon getFileTypeIcon() {
    switch (typeFile) {
      case 'pdf':
        return Icon(MdiIcons.filePdfBox, color: Colors.red, size: 28.r);
      case 'doc':
      case 'docx':
        return Icon(MdiIcons.fileWord, color: Colors.blue, size: 28.r);
      case 'xls':
      case 'xlsx':
        return Icon(MdiIcons.fileExcel, color: Colors.green, size: 28.r);
      case 'ppt':
      case 'pptx':
        return Icon(MdiIcons.filePowerpoint, color: Colors.orange, size: 28.r);
      case 'txt':
        return Icon(MdiIcons.file, color: Colors.grey, size: 28.r);
      case 'jpg':
      case 'jpeg':
      case 'png':
        return Icon(Icons.image, color: Colors.blue, size: 28.r);
      case 'zip':
        return Icon(Icons.archive, color: Colors.orange, size: 28.r);
      default:
        return Icon(Icons.insert_drive_file, color: Colors.grey, size: 28.r);
    }
  }
}
