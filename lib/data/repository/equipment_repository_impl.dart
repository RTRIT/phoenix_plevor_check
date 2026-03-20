import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:get/get.dart' hide FormData, MultipartFile;
import 'package:phoenix_plevor_check/data/api/network_client.dart';
import 'package:phoenix_plevor_check/data/response/equipment_list_response.dart';
import 'package:phoenix_plevor_check/domain/equipment_repository.dart';
import 'package:phoenix_plevor_check/model/equipment/category_quipment_model.dart';
import 'package:phoenix_plevor_check/model/equipment/complete/complete_job_form_model.dart';
import 'package:phoenix_plevor_check/model/equipment/complete/form_model.dart';
import 'package:phoenix_plevor_check/model/equipment/complete/form_value.dart';
import 'package:phoenix_plevor_check/model/equipment/cover_location_model.dart';
import 'package:phoenix_plevor_check/model/equipment/document_model.dart';
import 'package:phoenix_plevor_check/model/equipment/equipment_detail_model.dart';
import 'package:phoenix_plevor_check/model/equipment/history_model.dart';
import 'package:phoenix_plevor_check/model/equipment/interval_model.dart';
import 'package:phoenix_plevor_check/model/equipment/location_model.dart';
import 'package:phoenix_plevor_check/model/equipment/manufacture_model.dart';
import 'package:phoenix_plevor_check/model/equipment/person_model.dart';
import 'package:phoenix_plevor_check/model/equipment/position_model.dart';
import 'package:phoenix_plevor_check/model/equipment/property_model.dart';
import 'package:phoenix_plevor_check/model/equipment/qr_scan_response.dart';
import 'package:phoenix_plevor_check/model/equipment/recently_used_category.dart';
import 'package:phoenix_plevor_check/model/equipment/wizard_info_model.dart';
import 'package:phoenix_plevor_check/model/equipment_model.dart';
import 'package:phoenix_plevor_check/model/overview_model.dart';
import 'package:phoenix_plevor_check/utils/enum/equipment_status.dart';
import 'package:phoenix_plevor_check/utils/shared_pref/prefs_utils.dart';

class EquipmentRepositoryImpl implements EquipmentRepository {
  final _client = Get.find<HTTPProvider>();

  @override
  Future<OverviewModel> getOverview({bool? refresh = false}) async {
    try {
      var param = {
        'p': 'equipment',
        'a': 'overview',
        'token': PrefsUtils().userToken,
        'refresh': refresh == true ? 1 : null,
      };
      var response = await _client.makeGet(
        '',
        query: param,
        options: Options(
          receiveTimeout: const Duration(seconds: 90),
          sendTimeout: const Duration(seconds: 90),
        ),
      );
      return OverviewModel.fromMap(response);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<EquipmentListResponse> getEquipmentList({
    required EquipmentStatus status,
    required int page,
  }) async {
    var param = {
      'p': 'equipment',
      'a': 'listEquipmentByJob',
      'page': page.toString(),
      'limit': '20',
      'token': PrefsUtils().userToken,
      'status': status.name,
    };

    try {
      var response = await _client.makeGet('', query: param);
      return EquipmentListResponse.fromMap(response);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<EquipmentDetailModel> getDetail({required String equipmentId}) async {
    var params = {
      "p": "equipment",
      "a": "detail",
      "id": equipmentId,
      "token": appPrefs.userToken,
    };
    var response = await _client.makeGet('', query: params);
    return EquipmentDetailModel.fromMap(response);
  }

  @override
  Future<List<PropertyModel>> getProperties({required String equipmentId}) async {
    var params = {
      "p": "equipment",
      "a": "loadProperties",
      "id": equipmentId,
      "token": appPrefs.userToken,
    };
    var response = await _client.makeGet('', query: params);
    return response == null ? [] : List<PropertyModel>.from(response.map((x) => PropertyModel.fromMap(x)));
  }

  @override
  Future<List<DocumentModel>> getDocuments({required String equipmentId}) async {
    var params = {
      "p": "equipment",
      "a": "loadDocuments",
      "id": equipmentId,
      "token": appPrefs.userToken,
    };
    var response = await _client.makeGet('', query: params);
    return response == null ? [] : List<DocumentModel>.from(response.map((x) => DocumentModel.fromMap(x)));
  }

  @override
  Future<List<HistoryModel>> getHistories({required String equipmentId}) async {
    var params = {
      "p": "equipment",
      "a": "loadHistories",
      "id": equipmentId,
      "token": appPrefs.userToken,
    };
    var response = await _client.makeGet('', query: params);
    return response == null ? [] : List<HistoryModel>.from(response.map((x) => HistoryModel.fromMap(x)));
  }

  @override
  Future<List<EquipmentModel>> searchEquipment({required String keyword}) async {
    var params = {
      "p": "equipment",
      "a": "list",
      "token": appPrefs.userToken,
      "keyword": keyword,
    };

    var res = await _client.makeGet('', query: params);
    if (res == null) {
      return [];
    } else {
      return List<EquipmentModel>.from(res.map((x) => EquipmentModel.fromMap(x)));
    }
  }

  @override
  Future<void> equipmentExecute({
    required String equipmentId,
    required String jobId,
    required String action,
  }) async {
    var params = {
      "p": "equipment",
      "a": "execute",
      "token": appPrefs.userToken,
    };

    var formData = FormData.fromMap({
      "id": equipmentId,
      "job_id": jobId,
      "action": action,
    });

    await _client.makePost('', queryParameters: params, data: formData);
  }

  @override
  Future<List<EquipmentModel>> getListEquipmentByOperator({
    required String operatorId,
    required String operatorType,
  }) async {
    var params = {
      "p": "equipment",
      "a": "list",
      "token": appPrefs.userToken,
      "page": "1",
      "operator_id": operatorId,
      "operator_type": operatorType,
    };

    var res = await _client.makeGet('', query: params);
    if (res == null) {
      return [];
    } else {
      return List<EquipmentModel>.from(res.map((x) => EquipmentModel.fromMap(x)));
    }
  }

  @override
  Future<List<PersonModel>> getHRAll() async {
    var params = {
      "p": "hr",
      "a": "getAll",
      "token": appPrefs.userToken,
    };

    var res = await _client.makeGet('', query: params);
    if (res == null) {
      return [];
    } else {
      return List<PersonModel>.from(res.map((x) => PersonModel.fromMap(x)));
    }
  }

  @override
  Future<List<PositionModel>> getPositionTree() async {
    var params = {
      "p": "position",
      "a": "getTreePosition",
      "token": appPrefs.userToken,
    };

    var res = await _client.makeGet('', query: params);
    if (res == null) {
      return [];
    } else {
      return List<PositionModel>.from(res.map((x) => PositionModel.fromMap(x)));
    }
  }

  @override
  Future<void> handoutEquipment({
    required String equipmentId,
    required String operatorId,
    required String operatorType,
    required Uint8List signature,
  }) async {
    var params = {
      "p": "equipment",
      "a": "execute",
      "token": appPrefs.userToken,
    };

    var formData = FormData.fromMap({
      "id": equipmentId,
      "action": "handout",
      "operator_id": operatorId,
      "operator_type": operatorType,
      "file": MultipartFile.fromBytes(signature, filename: 'signature.png'),
    });

    await _client.makePost('', queryParameters: params, data: formData);
  }

  @override
  Future<List<CoverLocation>> loadLocations() async {
    var params = {
      "p": "equipment",
      "a": "loadLocations",
      "token": appPrefs.userToken,
    };

    var res = await _client.makeGet('', query: params);
    if (res == null) {
      return [];
    } else {
      return List<CoverLocation>.from(res.map((x) => CoverLocation.fromMap(x)));
    }
  }

  @override
  Future<List<CategoryEquipmentModel>> loadCategoryEquipments() async {
    var params = {
      "p": "category",
      "a": "LoadCategoryEquipment",
      "token": appPrefs.userToken,
    };

    var res = await _client.makeGet('', query: params);
    if (res == null) {
      return [];
    } else {
      return List<CategoryEquipmentModel>.from(res.map((x) => CategoryEquipmentModel.fromMap(x)));
    }
  }

  @override
  Future<List<LocationModel>> loadLocationsById({required String locationId}) async {
    var params = {
      "p": "equipment",
      "a": "loadLocations",
      "token": appPrefs.userToken,
      "location_id": locationId,
    };

    var res = await _client.makeGet('', query: params);
    if (res == null) {
      return [];
    } else {
      return List<LocationModel>.from(res.map((x) => LocationModel.fromMap(x)));
    }
  }

  @override
  Future<void> adjustLocation({required String equipmentId, required String locationId}) async {
    var params = {
      "p": "equipment",
      "a": "execute",
      "token": appPrefs.userToken,
    };

    var formData = FormData.fromMap({
      "id": equipmentId,
      "location_id": locationId,
      "operator_id": "",
      "operator_type": "",
      "action": "adjustlocation",
    });

    await _client.makePost('', queryParameters: params, data: formData);
  }

  @override
  Future<void> saveNote({
    required String equipmentId,
    required String? filePath,
    required String description,
  }) async {
    var params = {
      "p": "equipment",
      "a": "saveNote",
      "id": equipmentId,
      "token": appPrefs.userToken,
    };

    FormData formData;

    if (filePath != null) {
      String fileName = filePath.split('/').last;
      var multipartFile = await MultipartFile.fromFile(
        filePath,
        filename: fileName,
      );
      formData = FormData.fromMap({
        "description": description,
        "file": multipartFile,
      });
    } else {
      formData = FormData.fromMap({
        "description": description,
      });
    }

    await _client.makePost('', queryParameters: params, data: formData);
  }

  @override
  Future<void> takeBackEquipment({required String equipmentId}) async {
    var params = {
      "p": "equipment",
      "a": "execute",
      "token": appPrefs.userToken,
    };

    var formData = FormData.fromMap({
      "id": equipmentId,
      "action": "takeback",
    });

    return await _client.makePost('', queryParameters: params, data: formData);
  }

  @override
  Future<CompleteJobFormModel> getCompleteJobForm({required String jobId}) async {
    var params = {
      "p": "equipment",
      "a": "form",
      "job_id": jobId,
      "token": appPrefs.userToken,
    };
    var response = await _client.makeGet('', query: params);
    return CompleteJobFormModel.fromMap(response);
  }

  @override
  Future completeJob({
    required CompleteJobFormModel request,
    required String equipmentId,
    required String jobId,
    String? description,
  }) async {
    var params = {
      'p': 'equipment',
      'a': 'execute',
      'token': appPrefs.userToken,
    };

    var formData = FormData.fromMap({
      'action': 'completejob',
      'id': equipmentId,
      'job_id': jobId,
      'form': request.toRequest(),
      'description': description ?? ''
    });
    await _client.makePost('', queryParameters: params, data: formData);
  }

  @override
  Future<String> instantRepair({required String equipmentId}) async {
    var params = {
      "p": "equipment",
      "a": "execute",
      "token": appPrefs.userToken,
    };

    var formData = FormData.fromMap({
      "id": equipmentId,
      "action": "instantrepair",
    });

    var res = await _client.makePost('', queryParameters: params, data: formData);
    return res['message'];
  }

  @override
  Future<void> warrantyRepair({required String equipmentId, required String operatorId}) async {
    var params = {
      "p": "equipment",
      "a": "execute",
      "token": appPrefs.userToken,
    };

    var formData = FormData.fromMap({
      "id": equipmentId,
      "action": "warantyrepair",
      "operator_id": operatorId,
    });

    await _client.makePost('', queryParameters: params, data: formData);
  }

  @override
  Future<void> regularRepair({required String equipmentId, required String operatorId}) async {
    var params = {
      "p": "equipment",
      "a": "execute",
      "token": appPrefs.userToken,
    };

    var formData = FormData.fromMap({
      "id": equipmentId,
      "action": "regularrepair",
      "operator_id": operatorId,
    });

    await _client.makePost('', queryParameters: params, data: formData);
  }

  @override
  Future<void> delete({required String equipmentId}) async {
    var params = {
      "p": "equipment",
      "a": "execute",
      "token": appPrefs.userToken,
    };

    var formData = FormData.fromMap({
      "id": equipmentId,
      "action": "delete",
    });

    await _client.makePost('', queryParameters: params, data: formData);
  }

  @override
  Future<void> adjustCategory({required String equipmentId, required categoryId}) async {
    var params = {
      "p": "equipment",
      "a": "execute",
      "token": appPrefs.userToken,
    };

    var formData = FormData.fromMap({
      "id": equipmentId,
      "action": "adjustcategory",
      "cate_id": categoryId,
    });
    await _client.makePost('', queryParameters: params, data: formData);
  }

  @override
  Future<QrScanResponse> getByQRCode({required String qrCode}) async {
    var params = {
      "p": "equipment",
      "a": "detail",
      "token": appPrefs.userToken,
      "qrcode": qrCode,
    };

    var response = await _client.makeGet('', query: params);

    return QrScanResponse.fromMap(response);
  }

  @override
  Future<void> reassignRFIDChip({required String equipmentId, required String rfid}) async {
    var params = {
      "p": "equipment",
      "a": "execute",
      "token": appPrefs.userToken,
    };
    var formData = FormData.fromMap({
      "id": equipmentId,
      "action": "assignrfid",
      "rfid": rfid,
    });

    await _client.makePost('', queryParameters: params, data: formData);
  }

  @override
  Future<void> deleteRFID({required String equipmentId}) async {
    var params = {
      "p": "equipment",
      "a": "execute",
      "token": appPrefs.userToken,
    };

    var formData = FormData.fromMap({
      "id": equipmentId,
      "action": "deleterfid",
      "rfid": "",
    });

    await _client.makePost('', queryParameters: params, data: formData);
  }

  @override
  Future<void> adjustInterval({
    required String equipmentId,
    required String jobId,
    required IntervalModel intervalNumber,
    required IntervalModel intervalTime,
  }) async {
    var params = {
      'p': 'equipment',
      'a': 'execute',
      'token': appPrefs.userToken,
    };

    var formData = FormData.fromMap({
      'id': equipmentId,
      'job_id': jobId,
      'action': 'adjustinterval',
      'interval_number': intervalNumber.id ?? '',
      'interval_time': intervalTime.id ?? '',
    });

    await _client.makePost('', queryParameters: params, data: formData);
  }

  @override
  Future<void> adjustDueDate({
    required String equipmentId,
    required String jobId,
    required String date,
  }) async {
    var params = {
      'p': 'equipment',
      'a': 'execute',
      'token': appPrefs.userToken,
    };

    var formData = FormData.fromMap({
      'id': equipmentId,
      'job_id': jobId,
      'job_date': date,
      'action': 'adjustduedate',
    });

    await _client.makePost('', queryParameters: params, data: formData);
  }

  @override
  Future<WizardInfo> getWizardInfo({required String categoryId}) async {
    var params = {
      'p': 'equipment',
      'a': 'wizardInfo',
      'token': appPrefs.userToken,
      'id': categoryId,
    };

    var response = await _client.makePost('', queryParameters: params);
    return WizardInfo.fromMap(response);
  }

  @override
  Future<int?> saveWizard({
    required String categoryId,
    required String photoId,
    required String name,
    required String code,
  }) async {
    var params = {
      'p': 'equipment',
      'a': 'saveWizard',
      'token': appPrefs.userToken,
    };

    var dataMap = {
      'category_id': categoryId,
      'photo_id': photoId,
      'name': name,
      'code': code,
    };

    // Remove entries with empty values
    var nonEmptyDataMap = Map.fromEntries(dataMap.entries.where((entry) => entry.value.isNotEmpty));
    var formData = FormData.fromMap(nonEmptyDataMap);
    var response = await _client.makePost('', queryParameters: params, data: formData);
    return response;
  }

  @override
  Future<List<FormModel>> getEquipmentForm({required String equipmentId}) async {
    var params = {
      'p': 'equipment',
      'a': 'equipmentForm',
      'token': appPrefs.userToken,
      'id': equipmentId,
    };

    var response = await _client.makeGet('', query: params);
    return List<FormModel>.from(response.map((x) => FormModel.fromMap(x)));
  }

  @override
  Future<List<ManufacturerModel>> getManufacturer() async {
    var param = {
      'p': 'equipment',
      'a': 'data',
      'token': appPrefs.userToken,
    };

    var response = await _client.makeGet('', query: param);
    if (response['manufacturer'] != null) {
      return List<ManufacturerModel>.from(response['manufacturer'].map((x) => ManufacturerModel.fromMap(x)));
    } else {
      return [];
    }
  }

  @override
  Future<List<RecentlyUsedCategory>> getRecentlyUsedCategory() async {
    var param = {
      'p': 'equipment',
      'a': 'recentlyUsed',
      'token': appPrefs.userToken,
    };

    var response = await _client.makeGet('', query: param);
    if (response != null) {
      return List<RecentlyUsedCategory>.from(response.map((x) => RecentlyUsedCategory.fromMap(x)));
    } else {
      return [];
    }
  }

  @override
  Future<void> uploadPhoto({
    required String filePath,
    required String equipmentId,
  }) async {
    var params = {
      'p': 'equipment',
      'a': 'uploadPhoto',
      'token': appPrefs.userToken,
    };

    var multipartFile = await MultipartFile.fromFile(filePath);
    var formData = FormData.fromMap({
      'file': multipartFile,
      'id': equipmentId,
    });

    await _client.makePost('', queryParameters: params, data: formData);
  }

  @override
  Future<List<FormValue>> loadPhotos({required String equipmentId}) async {
    var params = {
      'p': 'equipment',
      'a': 'loadPhoto',
      'id': equipmentId,
      'token': appPrefs.userToken,
    };

    var response = await _client.makeGet('', query: params, ignoreError: true);
    if (response == null) {
      return [];
    } else {
      return List<FormValue>.from(response.map((x) => FormValue.fromMap(x)));
    }
  }

  @override
  Future<void> deletePhoto({required String photoID}) async {
    var params = {
      'p': 'equipment',
      'a': 'deletePhoto',
      'token': appPrefs.userToken,
    };

    var formData = FormData.fromMap({
      'id': photoID,
    });

    await _client.makePost('', queryParameters: params, data: formData);
  }

  @override
  Future<List<FormValue>> loadLinkedIO() async {
    var params = {
      'p': 'equipment',
      'a': 'linkedIO',
      'keyword': '',
      'page': '',
      'token': appPrefs.userToken,
    };

    var response = await _client.makeGet('', query: params);
    return List<FormValue>.from(response.map((x) => FormValue.fromMap(x)));
  }

  @override
  Future<List<FormValue>> loadLinkedEquipment() async {
    var params = {
      'p': 'equipment',
      'a': 'linkedEquipment',
      'keyword': '',
      'page': '',
      'token': appPrefs.userToken,
    };

    var response = await _client.makeGet('', query: params);
    return List<FormValue>.from(response.map((x) => FormValue.fromMap(x)));
  }

  @override
  Future<void> saveEquipment({
    required List<FormModel> forms,
    required String equipmentId,
  }) async {
    var params = {
      'p': 'equipment',
      'a': 'save',
      'id': equipmentId,
      'token': appPrefs.userToken,
    };

    var data = forms.map((e) => e.toMapForAdding()).toList();

    var formData = FormData.fromMap({
      'form': jsonEncode(json.encode(data)),
    });

    await _client.makePost('', queryParameters: params, data: formData);
  }

  @override
  Future<void> uploadDocument({
    required String filePath,
    required String equipmentId,
    required String name,
    required String remark,
    required String issueDate,
    required String type,
    required String version,
  }) async {
    var params = {
      'p': 'equipment',
      'a': 'uploadDocument',
      'token': appPrefs.userToken,
    };

    var multipartFile = await MultipartFile.fromFile(
      filePath,
      filename: filePath.split('/').last,
    );

    var formData = FormData.fromMap({
      'file': multipartFile,
      'id': equipmentId,
      'name': name,
      'issue_date': issueDate,
      'remake': "1",
      'type': type,
      'version': version,
    });

    await _client.makePost(
      '',
      queryParameters: params,
      data: formData,
      options: Options(
        receiveTimeout: const Duration(minutes: 10),
        sendTimeout: const Duration(minutes: 10),
      ),
    );
  }

  @override
  Future<void> deleteDocument({required String documentId}) async {
    var params = {
      'p': 'equipment',
      'a': 'deleteDocument',
      'id': documentId,
      'token': appPrefs.userToken,
    };

    await _client.makeGet('', query: params);
  }

  @override
  Future<void> reactiveEquipment({required String equipmentId}) async {
    var params = {
      'p': 'equipment',
      'a': 'execute',
      'token': appPrefs.userToken,
    };

    var formData = FormData.fromMap({
      'id': equipmentId,
      'action': 'reactive',
    });

    await _client.makePost('', queryParameters: params, data: formData);
  }

  @override
  Future<List<FormValue>> searchLinkedEquipments({required String keyword}) async {
    var params = {
      'p': 'equipment',
      'a': 'linkedEquipment',
      'keyword': keyword,
      'page': '',
      'token': appPrefs.userToken,
    };

    var response = await _client.makeGet('', query: params);
    return List<FormValue>.from(response.map((x) => FormValue.fromMap(x)));
  }

  @override
  Future<EquipmentDetailModel> getDetailByRFID({required String rfid}) async {
    var params = {
      'p': 'equipment',
      'a': 'detail',
      'rfid': rfid,
      'token': appPrefs.userToken,
    };

    var response = await _client.makeGet('', query: params);
    return EquipmentDetailModel.fromMap(response);
  }

  @override
  Future<void> inactiveJob({required String jobId, required String equipmentId}) async {
    var params = {
      'p': 'equipment',
      'a': 'execute',
      'token': appPrefs.userToken,
    };

    var formData = FormData.fromMap({
      'id': equipmentId,
      'job_id': jobId,
      'action': 'inactivejob',
    });

    await _client.makePost('', queryParameters: params, data: formData);
  }

  @override
  Future<void> adjustOperator({
    required String equipmentId,
    required String operatorId,
    required String operatorType,
  }) async {
    var params = {
      'p': 'equipment',
      'a': 'execute',
      'token': appPrefs.userToken,
    };

    var formData = FormData.fromMap({
      'id': equipmentId,
      'operator_id': operatorId,
      'operator_type': operatorType,
      'action': 'adjustoperator',
    });

    await _client.makePost('', queryParameters: params, data: formData);
  }

  @override
  Future<void> adjustEquipmentRecognition({
    required String equipmentId,
    required String operatorId,
    required String operatorType,
  }) async {
    var params = {
      'p': 'equipment',
      'a': 'execute',
      'token': appPrefs.userToken,
    };

    var formData = FormData.fromMap({
      'id': equipmentId,
      'operator_id': operatorId,
      'operator_type': operatorType,
      'action': 'adjustoperatorrecognition',
    });

    await _client.makePost('', queryParameters: params, data: formData);
  }
}
