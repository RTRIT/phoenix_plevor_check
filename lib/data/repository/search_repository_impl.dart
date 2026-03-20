import 'package:get/get.dart';
import 'package:phoenix_plevor_check/data/api/network_client.dart';
import 'package:phoenix_plevor_check/data/response/equipment_list_response.dart';
import 'package:phoenix_plevor_check/domain/search_repository.dart';
import 'package:phoenix_plevor_check/model/equipment/position_model.dart';
import 'package:phoenix_plevor_check/model/search/hr_assigned_model.dart';
import 'package:phoenix_plevor_check/utils/app_const.dart';
import 'package:phoenix_plevor_check/utils/shared_pref/prefs_utils.dart';

class SearchRepositoryImpl implements SearchRepository {
  final _client = Get.find<HTTPProvider>();

  @override
  Future<List<HRAssignModel>> getHRAssigned() async {
    var param = {
      'p': 'hr',
      'a': 'getHRAssignedEquipment',
      'token': appPrefs.userToken,
    };

    final response = await _client.makeGet('', query: param);
    if (response == null) {
      return [];
    } else {
      return List<HRAssignModel>.from(response.map((x) => HRAssignModel.fromMap(x)));
    }
  }

  @override
  Future<List<PositionModel>> getPositionAssigned() async {
    var params = {
      "p": "position",
      "a": "getTreePositionAssignedEquipment",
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
  Future<EquipmentListResponse> searchEquipment({
    HRAssignModel? person,
    PositionModel? position,
    String? keyword,
    bool isArchived = false,
    required int page,
  }) async {
    String operatorType = '';

    if (person != null) {
      operatorType = 'person';
    } else if (position != null) {
      operatorType = 'position';
    }

    var params = {
      "p": "equipment",
      "a": "list",
      "token": appPrefs.userToken,
      "operator_type": operatorType,
      "limit": AppConst.limit,
      "archived": isArchived ? 1 : 0,
      "operator_id": person?.id ?? position?.id ?? '',
      "version": 2,
      "keyword": keyword,
      "page": page,
    }.removeEmptyValue();

    var res = await _client.makeGet('', query: params);
    return EquipmentListResponse.fromMap(res);
  }
}

extension on Map<String,dynamic> {
  Map<String,dynamic> removeEmptyValue() {
    return this..removeWhere((key, value) => value == null || value == '');
  }
}