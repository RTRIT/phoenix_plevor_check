import 'package:get/get.dart';
import 'package:phoenix_plevor_check/domain/auth_repository.dart';
import 'package:phoenix_plevor_check/domain/equipment_repository.dart';
import 'package:phoenix_plevor_check/utils/loading/loading_utils.dart';
import 'package:phoenix_plevor_check/utils/routes/app_navigators.dart';
import 'package:phoenix_plevor_check/utils/shared_pref/prefs_utils.dart';

import 'home_binding.dart';

class HomeController extends GetxController {
  final HomeBinding binding = HomeBinding();

  final EquipmentRepository _overviewRepository;
  final AuthRepository _authRepository;

  HomeController(this._overviewRepository, this._authRepository);

  void getOverview({bool? isRefresh, bool? hasLoading = true}) async {
    try {
      if (hasLoading == true) {
        LoadingUtils.showLoading();
      }
      binding.overview.value = await _overviewRepository.getOverview(refresh: isRefresh);
      LoadingUtils.hideLoading();
      if (isRefresh == true && hasLoading == true) {
        LoadingUtils.showMessage('K_15'.tr);
      }
    } catch (e) {
      LoadingUtils.hideLoading();
      LoadingUtils.showError(e);
    }
  }

  @override
  void onInit() {
    super.onInit();
    getOverview();
  }

  void logout() async {
    LoadingUtils.showLoading();
    try {
      await _authRepository.logout();
      PrefsUtils().clear();
      LoadingUtils.hideLoading();
      AppNavigators.gotoSplash();
    } catch (e) {
      LoadingUtils.hideLoading();
      LoadingUtils.showError(e);
    }
  }
}
