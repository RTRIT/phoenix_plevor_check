import 'package:phoenix_plevor_check/data/response/equipment_list_response.dart';
import 'package:phoenix_plevor_check/model/equipment/position_model.dart';
import 'package:phoenix_plevor_check/model/search/hr_assigned_model.dart';

abstract class SearchRepository {
  Future<List<HRAssignModel>> getHRAssigned();

  Future<List<PositionModel>> getPositionAssigned();

  Future<EquipmentListResponse> searchEquipment({
    HRAssignModel? person,
    String? keyword,
    PositionModel? position,
    bool isArchived = false,
    required int page,
  });
}
