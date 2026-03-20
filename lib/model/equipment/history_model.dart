import 'dart:convert';

class HistoryModel {
  final String? personName;
  final String? username;
  final String? photo;
  final String? description;
  final String? note;
  final AttachFile? attachFile;
  final String? noteFileName;
  final String? noteFileSaved;
  final DateTime? createdDate;

  HistoryModel({
    this.personName,
    this.username,
    this.photo,
    this.description,
    this.note,
    this.attachFile,
    this.noteFileName,
    this.noteFileSaved,
    this.createdDate,
  });

  factory HistoryModel.fromJson(String str) =>
      HistoryModel.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory HistoryModel.fromMap(Map<String, dynamic> json) => HistoryModel(
        personName: json["personName"],
        username: json["username"],
        photo: json["photo"],
        description: json["description"],
        note: json["note"],
        attachFile: json["attachFile"] == null
            ? null
            : AttachFile.fromMap(json["attachFile"]),
        noteFileName: json["NoteFileName"],
        noteFileSaved: json["NoteFileSaved"],
        createdDate: json["createdDate"] == null
            ? null
            : DateTime.parse(json["createdDate"]),
      );

  Map<String, dynamic> toMap() => {
        "personName": personName,
        "username": username,
        "photo": photo,
        "description": description,
        "note": note,
        "attachFile": attachFile?.toMap(),
        "NoteFileName": noteFileName,
        "NoteFileSaved": noteFileSaved,
        "createdDate": createdDate?.toIso8601String(),
      };
}

class AttachFile {
  final String? name;
  final String? url;

  AttachFile({
    this.name,
    this.url,
  });

  factory AttachFile.fromJson(String str) =>
      AttachFile.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory AttachFile.fromMap(Map<String, dynamic> json) => AttachFile(
        name: json["name"],
        url: json["url"],
      );

  Map<String, dynamic> toMap() => {
        "name": name,
        "url": url,
      };

  String? getUrl() {
    if (url == null || url == '') {
      return null;
    } else {
      return url;
    }
  }
}
