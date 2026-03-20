import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:phoenix_plevor_check/domain/equipment_repository.dart';
import 'package:phoenix_plevor_check/model/equipment/category_quipment_model.dart';
import 'package:phoenix_plevor_check/utils/loading/loading_utils.dart';
import 'package:phoenix_plevor_check/utils/routes/app_navigators.dart';

import 'select_category_binding.dart';

class SelectCategoryController extends GetxController {
  final SelectCategoryBinding binding = SelectCategoryBinding();

  final EquipmentRepository _equipmentRepository;

  SelectCategoryController(this._equipmentRepository);

  @override
  void onInit() {
    super.onInit();
    loadCategoryEquipments();
  }

  final searchFieldController = TextEditingController();

  void loadCategoryEquipments() async {
    LoadingUtils.showLoading();
    try {
      final categories = await _equipmentRepository.loadCategoryEquipments();
      binding.categories.addAll(categories);
      binding.displayCategories.addAll(categories);
      binding.displayCategories.refresh();
      binding.categories.refresh();
      LoadingUtils.hideLoading();
    } catch (e) {
      LoadingUtils.hideLoading();
      LoadingUtils.showError(e);
    }
  }

  void getWizardInfo() async {
    LoadingUtils.showLoading();
    try {
      final wizardInfo = await _equipmentRepository.getWizardInfo(categoryId: binding.selectedCategory?.id ?? '');
      AppNavigators.gotoSelectBasicInfo(wizard: wizardInfo);
      LoadingUtils.hideLoading();
    } catch (e) {
      LoadingUtils.hideLoading();
      LoadingUtils.showError(e);
    }
  }

  Future<List<CategoryEquipmentModel>> searchByName(String pattern) async {
    if (pattern.isEmpty) {
      binding.displayCategories.assignAll(binding.categories);
      return binding.displayCategories;
    }
    final result = binding.categories.where((element) => element.name?.toLowerCase().contains(pattern.toLowerCase()) ?? false).toList();
    binding.displayCategories.assignAll(result);
    return binding.displayCategories;
  }

  @override
  void onClose() {
    super.onClose();
    searchFieldController.dispose();
  }
}
