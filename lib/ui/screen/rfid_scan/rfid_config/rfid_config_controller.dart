import 'package:get/get.dart';
import 'package:phoenix_plevor_check/utils/log/my_logger.dart';
import 'package:phoenix_plevor_check/utils/shared_pref/prefs_utils.dart';
import 'package:radio_group_v2/radio_group_v2.dart';
import 'rfid_config_binding.dart';

class RFIDConfigController extends GetxController {
  final RFIDConfigBinding binding = RFIDConfigBinding();

  final RadioGroupController frequencyController = RadioGroupController();
  final RadioGroupController communicationController = RadioGroupController();

  @override
  void onReady() {
    initSelected();
    super.onReady();
  }

  initSelected() {
    var frequencyType = appPrefs.androidFrequencyType;
    var communicationType = appPrefs.androidDeviceCommunicationType;

    frequencyController.selectAt(binding.frequencies.indexOf(frequencyType));
    communicationController
        .selectAt(binding.communicationTypes.indexOf(communicationType));
  }

  void onFrequencyChanged(String value) {
    MyLogger.d("onFrequencyChanged $value");
    appPrefs.androidFrequencyType = value;
  }

  void onCommunicationChanged(String value) {
    MyLogger.d("onCommunicationChanged $value");
    appPrefs.androidDeviceCommunicationType = value;
  }
}
