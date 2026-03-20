import 'dart:convert';

import 'package:phoenix_plevor_check/model/equipment/action_model.dart';
import 'package:phoenix_plevor_check/model/equipment/caretaker_model.dart';
import 'package:phoenix_plevor_check/model/equipment/interval_list_model.dart';
import 'package:phoenix_plevor_check/model/equipment/interval_model.dart';
import 'package:phoenix_plevor_check/model/equipment/job_model.dart';
import 'package:phoenix_plevor_check/model/equipment/linked_model.dart';
import 'package:phoenix_plevor_check/model/equipment/manufacture_model.dart';
import 'package:phoenix_plevor_check/model/equipment/operator_model.dart';
import 'package:phoenix_plevor_check/model/equipment/photo_model.dart';
import 'package:phoenix_plevor_check/model/equipment/qr_settings_model.dart';
import 'package:phoenix_plevor_check/model/equipment/repair_position_model.dart';

import 'labels/equipment_labels_model.dart';

class EquipmentDetailModel {
  final String? id;
  final String? name;
  final String? avatar;
  final List<PhotoModel>? photo;
  final String? type;
  final QRSetting? qrSettings;
  final String? qr;
  final String? serialNumber;
  final String? code;
  final String? code2;
  final String? description;
  final String? rfid;
  final String? yearConstr;
  final String? location;
  final List<OperatorModel>? operator;
  final List<LinkedModel>? linkedIo;
  final List<LinkedModel>? linkedEquipment;
  final List<CaretakerModel>? caretaker;
  final List<String>? category;
  final List<ManufacturerModel>? manufacturer;
  final List<JobModel>? job;
  final List<ActionModel>? action;
  final List<RepairPositionModel>? repairPosition;
  final IntervalList? intervalList;
  final EquipmentLabelsModel? labels;
  final bool? archived;

  EquipmentDetailModel({
    this.id,
    this.name,
    this.avatar,
    this.photo,
    this.type,
    this.qr,
    this.qrSettings,
    this.serialNumber,
    this.code,
    this.code2,
    this.description,
    this.rfid,
    this.yearConstr,
    this.location,
    this.operator,
    this.linkedIo,
    this.linkedEquipment,
    this.caretaker,
    this.category,
    this.manufacturer,
    this.job,
    this.action,
    this.repairPosition,
    this.intervalList,
    this.labels,
    this.archived,
  });

  factory EquipmentDetailModel.fromJson(String str) =>
      EquipmentDetailModel.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory EquipmentDetailModel.fromMap(Map<String, dynamic> json) =>
      EquipmentDetailModel(
        id: json["id"],
        name: json["name"],
        avatar: json["avatar"],
        photo: json["photo"] == null
            ? []
            : List<PhotoModel>.from(
                json["photo"]!.map((x) => PhotoModel.fromMap(x))),
        qrSettings: json["qrSetting"] == null
            ? null
            : QRSetting.fromJson(json["qrSetting"]),
        type: json["type"],
        qr: json["qr"],
        serialNumber: json["serialNumber"],
        code: json["code"],
        code2: json["code2"],
        description: json["description"],
        rfid: json["rfid"],
        yearConstr: json["yearConstr"],
        location: json["location"],
        operator: json["operator"] == null
            ? []
            : List<OperatorModel>.from(
                json["operator"]!.map((x) => OperatorModel.fromMap(x))),
        linkedIo: json["linkedIO"] == null
            ? []
            : List<LinkedModel>.from(
                json["linkedIO"]!.map((x) => LinkedModel.fromMap(x))),
        linkedEquipment: json["linkedEquipment"] == null
            ? []
            : List<LinkedModel>.from(
                json["linkedEquipment"]!.map((x) => LinkedModel.fromMap(x))),
        caretaker: json["caretaker"] == null
            ? []
            : List<CaretakerModel>.from(
                json["caretaker"]!.map((x) => CaretakerModel.fromMap(x))),
        category: json["category"] == null
            ? []
            : List<String>.from(json["category"]!.map((x) => x)),
        manufacturer: json["manufacturer"] == null
            ? []
            : List<ManufacturerModel>.from(
                json["manufacturer"]!.map((x) => ManufacturerModel.fromMap(x))),
        job: json["job"] == null
            ? []
            : List<JobModel>.from(json["job"]!.map((x) => JobModel.fromMap(x))),
        action: json["action"] == null
            ? []
            : List<ActionModel>.from(
                json["action"]!.map((x) => ActionModel.fromMap(x))),
        repairPosition: json["repairPosition"] == null
            ? []
            : List<RepairPositionModel>.from(json["repairPosition"]!
                .map((x) => RepairPositionModel.fromMap(x))),
        intervalList: json["intervalList"] == null
            ? null
            : IntervalList.fromMap(json["intervalList"]),
        labels: json["labels"] == null ? null : EquipmentLabelsModel.fromMap(json["labels"]),
        archived: json["archived"] == "1" ? true : false,
      );

  Map<String, dynamic> toMap() => {
        "id": id,
        "name": name,
        "avatar": avatar,
        "photo": photo == null
            ? []
            : List<dynamic>.from(photo!.map((x) => x.toMap())),
        "type": type,
        "serialNumber": serialNumber,
        "code": code,
        "code2": code2,
        "description": description,
        "rfid": rfid,
        "yearConstr": yearConstr,
        "location": location,
        "operator": operator == null
            ? []
            : List<dynamic>.from(
                operator!.map((x) => x.toMap())),
        "linkedIO": linkedIo == null
            ? []
            : List<dynamic>.from(linkedIo!.map((x) => x.toMap())),
        "linkedEquipment": linkedEquipment == null
            ? []
            : List<dynamic>.from(linkedEquipment!.map((x) => x.toMap())),
        "caretaker": caretaker == null
            ? []
            : List<dynamic>.from(caretaker!.map((x) => x.toMap())),
        "category":
            category == null ? [] : List<dynamic>.from(category!.map((x) => x)),
        "manufacturer": manufacturer == null
            ? []
            : List<dynamic>.from(manufacturer!.map((x) => x.toMap())),
        "job":
            job == null ? [] : List<dynamic>.from(job!.map((x) => x.toMap())),
        "action": action == null
            ? []
            : List<dynamic>.from(action!.map((x) => x.toMap())),
        "repairPosition": repairPosition == null
            ? []
            : List<dynamic>.from(repairPosition!.map((x) => x.toMap())),
        "intervalList": intervalList?.toMap(),
      };

  IntervalModel? getIntervalNumber(){
    var intervalNumber = job!.first.interval?.split(' ').first;
    try {
      return intervalList!.intervalNumber!.firstWhere((element) => element.value == intervalNumber);
    } catch (e) {
      return null;
    }
  }

  IntervalModel? getIntervalTime(){
    var intervalNumber = job!.first.interval?.split(' ')[1];
    try {
      return intervalList!.intervalTime!.firstWhere((element) => intervalNumber!.toLowerCase().contains(element.id!.toLowerCase()));
    } catch (e) {
      return null;
    }
  }
}
