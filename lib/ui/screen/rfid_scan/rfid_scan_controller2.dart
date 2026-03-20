import 'dart:async';
import 'dart:io';

import 'package:get/get.dart';
import 'package:micro_sensys/micro_sensys.dart';
import 'package:pausable_timer/pausable_timer.dart';
import 'package:phoenix_plevor_check/domain/equipment_repository.dart';
import 'package:phoenix_plevor_check/utils/extension/string_extension.dart';
import 'package:phoenix_plevor_check/utils/loading/loading_utils.dart';
import 'package:phoenix_plevor_check/utils/log/my_logger.dart';
import 'package:phoenix_plevor_check/utils/routes/app_navigators.dart';
import 'package:phoenix_plevor_check/utils/routes/app_routes.dart';

import 'rfid_scan_binding.dart';

class RfidScanController2 extends SuperController {
  final RfidScanBinding binding = RfidScanBinding();

  final EquipmentRepository _equipmentRepository;

  RfidScanController2(this._equipmentRepository);

  final _microSensysPlugin = MicroSensys();
  RxString platformVersion = '-'.obs;

  PausableTimer? loopScan;

  StreamSubscription? _iosTagsSubscription;
  StreamSubscription<String>? _iosStatusSubscription;

  RxBool isIdentifying = false.obs;

  // region the statuses
  RxBool initialized2 = false.obs;
  RxBool connected = false.obs;
  //endregion region statuses

  //region newVariables
  RxString iosDeviceStatusMsg = ''.obs;
  RxString iosDeviceName = ''.obs;
  RxBool iosConnected = false.obs;
  //endregion newVariables
  RxString rfidCode = ''.obs;


  @override
  void onInit() {
    super.onInit();
    _microSensysPlugin.getPlatformVersion().then((value) {
      platformVersion.value = value.toString();
    }).catchError((onError) {
      platformVersion.value = onError.toString();
    });

    ever(iosDeviceStatusMsg, (callback) => {iosConnected.value = callback.contains('Connected')});
    if (Platform.isAndroid) {
      // initReader();
      initStatus();
    }

    if (Platform.isIOS) {
      initIOsMessageStatus();
    }
  }

  @override
  void onReady() {
    super.onReady();
    // initReaderAndStartInLoop();
  }

  @override
  void dispose() {
    super.dispose();

  }

  @override
  void onClose() {
    super.onClose();
  }

  void handleRfId({required String rfidTag}) async {
    rfidCode.value = rfidTag.removeAllWhitespace;
    if (Get.currentRoute != AppRoutes.equipmentDetail) {
      onNavigate(rfidTag: rfidTag);
    } else {
      Get.snackbar('title', 'message');
    }
  }

  void onNavigate({required String rfidTag}) async {
    LoadingUtils.showLoading();
    try {
      var equipment = await _equipmentRepository.getDetailByRFID(rfid: rfidTag.removeAllWhitespace);
      if (equipment.id == null) {
        throw Exception('Equipment not found!');
      }
      AppNavigators.gotoEquipmentDetail(equipmentId: equipment.id!);
      LoadingUtils.hideLoading();
    } catch (e) {
      LoadingUtils.hideLoading();
      LoadingUtils.showError(e);
    }
  }

  void clearTag() async {
    var tag = '';
    LoadingUtils.showLoading();
    try {
      var equipment = await _equipmentRepository.getDetailByRFID(rfid: tag);
      if (equipment.id == null) {
        throw Exception('Equipment not found!');
      }
      await _equipmentRepository.deleteRFID(equipmentId: equipment.id!);
      LoadingUtils.hideLoading();
    } catch (e) {
      LoadingUtils.hideLoading();
      LoadingUtils.showError(e);
    }
  }

  void initReader({String? deviceName}) {
    if (Platform.isIOS) {
      _microSensysPlugin.initIOSReader(deviceName: deviceName ?? '').then((value) async {
        MyLogger.e("initReader OK: $value");
      }).catchError((onError) {
        MyLogger.e("initReader ERROR: $onError");
        Get.showSnackbar(GetSnackBar(
          message: onError.toString(),
        ));
      });
    } else {
      _microSensysPlugin.initReader().then((value) async {
        MyLogger.e("initReader OK: $value");
      }).catchError((onError) {
        MyLogger.e("initReader ERROR: $onError");
        Get.showSnackbar(GetSnackBar(
          message: onError.toString(),
        ));
      });
    }
  }

  void initReaderAndStartInLoop({String? deviceName}) {
    if (Platform.isIOS) {
      if (iosConnected.isFalse) {
        _microSensysPlugin.initIOSReader(deviceName: binding.iosDeviceName.value).then((value) async {
          MyLogger.e("_microSensysPlugin.initReader().then");
        }).catchError((onError) {
          MyLogger.e("initReader ERROR: $onError");
          Get.showSnackbar(GetSnackBar(
            message: onError.toString(),
          ));
        });
      }

    } else {
      _microSensysPlugin.initReader().then((value) async {
        MyLogger.e("_microSensysPlugin.initReader().then");
        Future.delayed(const Duration(seconds: 1), () async {
          identifyInLoop();
        });
      }).catchError((onError) {
        MyLogger.e("initReader ERROR: $onError");
        Get.showSnackbar(GetSnackBar(
          message: onError.toString(),
        ));
      });
    }
  }

  void identifyTag() {
    MyLogger.e("Start identifyTag");
    _microSensysPlugin.identifyTag().then((value) {
      MyLogger.e("identifyTag OK: $value");
      handleRfId(rfidTag: value.toString());
    }).catchError((onError) {
      MyLogger.e("identifyTag ERROR: $onError");
    });
  }

  void identifyInLoop() {
    MyLogger.d("Start  identifyInLoop");
    cancelLoopIdentify();
    isIdentifying.value = true;

    loopScan = PausableTimer.periodic(
      Duration(seconds: Platform.isAndroid ? 2 : 1),
      () {
        MyLogger.e("Dart call identifyInLoop");

        _microSensysPlugin.identifyTag().then((value) {
          MyLogger.e("identifyInLoop OK: $value");
          handleRfId(rfidTag: value.toString());
        }).catchError((onError) {
          MyLogger.e("identifyInLoop ERROR: $onError");
        });
      },
    )..start();
  }

  void checkConnected({bool? showLog = false}) {
    MyLogger.d("CHECK CONNECTED start");
    _microSensysPlugin.checkConnected().then((value) {
      MyLogger.d("CHECK CONNECTED value: $value");
      if (value != null) {
        connected.value = value;
      }
      if (showLog == true) {
        MyLogger.e("isConnected OK: $value");
      }
    }).catchError((onError) {
      MyLogger.e("isConnected ERROR: $onError");
    });
  }

  void checkInitialized({bool? showLog = false}) {
    _microSensysPlugin.checkInitialized().then((value) {
      if (value != null) {
        initialized2.value = value;
      }
      if (showLog == true) {
        MyLogger.e("checkInitialized OK: $value");
      }
    }).catchError((onError) {
      MyLogger.e("checkInitialized ERROR: $onError");
    });
  }

  void initStatus() {
    Timer.periodic((const Duration(seconds: 1)), (timer) {
      checkConnected();
      checkInitialized();
    });
  }

  void listenIOsStream() {
    _iosTagsSubscription = _microSensysPlugin.listenTags().listen((event) {
      if (event.toFormattedHex().isNotEmpty && !event.toString().startsWith('MicroSensysPlugin')) {
        handleRfId(rfidTag: event.toFormattedHex());
      }
    });
  }

  void disConnect({required bool showLog}) {
    _microSensysPlugin.disConnect();
    cancelLoopIdentify();
  }

  mDispose() {
    rfidCode.value = '';
    connected.value = false;
    initialized2.value = false;
    cancelLoopIdentify();
    disConnect(showLog: false);

    //ios
    _iosStatusSubscription?.cancel();
    _iosTagsSubscription?.cancel();
  }

  void onConnectedBluetoothName(String deviceName) {
    initReader(deviceName: deviceName);
    binding.iosDeviceName.value = deviceName;
    Future.delayed(const Duration(seconds: 4), () {
      listenIOsStream();
      initReaderAndStartInLoop();
    });
  }

  void initIOsMessageStatus() {
    _iosStatusSubscription = _microSensysPlugin.iosListenStatus().listen((event) {
      MyLogger.d("initIOsMessageStatus: ${event}");
      iosDeviceStatusMsg.value = event;
      if(event.contains('Disconnected')) {
        cancelLoopIdentify();
      }
    });
  }

  void cancelLoopIdentify() {
    MyLogger.d("scancelLoopIdentify");
    Get.forceAppUpdate();
    loopScan?.pause();
    loopScan = null;
  }


  void toggleIdentify() {
    if (isIdentifying.isTrue) {
      cancelLoopIdentify();
      isIdentifying.value = false;
    } else {
      identifyInLoop();
    }
  }

  //region supper controller override
  @override
  void onDetached() {

  }

  @override
  void onHidden() {

  }

  @override
  void onInactive() {

  }

  @override
  void onPaused() {

  }

  @override
  void onResumed() {

  }
  //endregion supper controller override
}
