// To parse this JSON data, do
//
//     final qrScanResponse = qrScanResponseFromMap(jsonString);

import 'dart:convert';

QrScanResponse qrScanResponseFromMap(String str) => QrScanResponse.fromMap(json.decode(str));

String qrScanResponseToMap(QrScanResponse data) => json.encode(data.toMap());

class QrScanResponse {
  final String? id;
  final Labels? labels;

  QrScanResponse({
    this.id,
    this.labels,
  });

  factory QrScanResponse.fromMap(Map<String, dynamic> json) => QrScanResponse(
    id: json["id"],
    labels: json["labels"] == null ? null : Labels.fromMap(json["labels"]),
  );

  Map<String, dynamic> toMap() => {
    "id": id,
    "labels": labels?.toMap(),
  };
}

class Labels {
  final String? name;
  final String? type;
  final String? serialNumber;
  final String? code;
  final String? code2;
  final String? description;
  final String? rfid;
  final String? yearConstr;
  final String? location;
  final String? labelsOperator;
  final String? linkedIo;
  final String? linkedEquipment;
  final String? caretaker;
  final String? manufacturer;
  final String? category;

  Labels({
    this.name,
    this.type,
    this.serialNumber,
    this.code,
    this.code2,
    this.description,
    this.rfid,
    this.yearConstr,
    this.location,
    this.labelsOperator,
    this.linkedIo,
    this.linkedEquipment,
    this.caretaker,
    this.manufacturer,
    this.category,
  });

  factory Labels.fromMap(Map<String, dynamic> json) => Labels(
    name: json["name"],
    type: json["type"],
    serialNumber: json["serialNumber"],
    code: json["code"],
    code2: json["code2"],
    description: json["description"],
    rfid: json["rfid"],
    yearConstr: json["yearConstr"],
    location: json["location"],
    labelsOperator: json["operator"],
    linkedIo: json["linkedIO"],
    linkedEquipment: json["linkedEquipment"],
    caretaker: json["caretaker"],
    manufacturer: json["manufacturer"],
    category: json["category"],
  );

  Map<String, dynamic> toMap() => {
    "name": name,
    "type": type,
    "serialNumber": serialNumber,
    "code": code,
    "code2": code2,
    "description": description,
    "rfid": rfid,
    "yearConstr": yearConstr,
    "location": location,
    "operator": labelsOperator,
    "linkedIO": linkedIo,
    "linkedEquipment": linkedEquipment,
    "caretaker": caretaker,
    "manufacturer": manufacturer,
    "category": category,
  };
}
