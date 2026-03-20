import 'dart:async';
import 'dart:io';

import 'package:get/get.dart';
import 'package:micro_sensys/micro_sensys.dart';
import 'package:phoenix_plevor_check/domain/equipment_repository.dart';
import 'package:phoenix_plevor_check/utils/extension/string_extension.dart';
import 'package:phoenix_plevor_check/utils/loading/loading_utils.dart';
import 'package:phoenix_plevor_check/utils/log/my_logger.dart';
import 'package:phoenix_plevor_check/utils/routes/app_navigators.dart';

import 'rfid_scan_binding.dart';

class RfidScanController extends GetxController {
  final RfidScanBinding binding = RfidScanBinding();

  final EquipmentRepository _equipmentRepository;

  RfidScanController(this._equipmentRepository);

  final _microSensysPlugin = MicroSensys();
  RxString platformVersion = '-'.obs;

  Timer? loopScan;

  StreamSubscription? _iosTagsSubscription;
  StreamSubscription<String>? _iosStatusSubscription;

  @override
  void onInit() {
    super.onInit();
    _microSensysPlugin.getPlatformVersion().then((value) {
      platformVersion.value = value.toString();
    }).catchError((onError) {
      platformVersion.value = onError.toString();
    });

    ever(
        binding.iosDeviceStatusMsg,
        (callback) =>
            {binding.iosConnected.value = callback.contains('Connected')});
    _microSensysPlugin
        .initIOSReader(deviceName: binding.iosDeviceName.value)
        .then((value) async {
      MyLogger.e("_microSensysPlugin.initReader().then");
    }).catchError((onError) {
      MyLogger.e("initReader ERROR: $onError");
      Get.showSnackbar(GetSnackBar(
        message: onError.toString(),
      ));
    });
    if (Platform.isAndroid) {
      initReader();
      initStatus();
    }

    if (Platform.isIOS) {
      initIOsMessageStatus();
    }
  }

  @override
  void onReady() {
    super.onReady();
    initReaderAndStartInLoop();
  }

  @override
  void dispose() {
    super.dispose();
    mDispose();
  }

  @override
  void onClose() {
    super.onClose();
    mDispose();
  }

  void handleRfId({required String rfidTag}) async {
    binding.rfidCode.value = rfidTag;

    LoadingUtils.showLoading();
    try {
      var equipment = await _equipmentRepository.getDetailByRFID(
          rfid: rfidTag.removeAllWhitespace);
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
      _microSensysPlugin
          .initIOSReader(deviceName: deviceName ?? '')
          .then((value) async {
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
    MyLogger.e(
        "initReaderAndStartInLoop called - Platform: ${Platform.isIOS ? 'iOS' : 'Android'}");

    if (Platform.isIOS) {
      MyLogger.e("iOS Connected status: ${binding.iosConnected.value}");

      if (binding.iosConnected.isFalse) {
        MyLogger.e("Device not connected, attempting to initialize reader");
        _microSensysPlugin
            .initIOSReader(deviceName: binding.iosDeviceName.value)
            .then((value) async {
          MyLogger.e("_microSensysPlugin.initReader().then - value: $value");
        }).catchError((onError) {
          MyLogger.e("initReader ERROR: $onError");
          Get.showSnackbar(GetSnackBar(
            message: onError.toString(),
          ));
        });

        // Wait for connection before starting scan
        Future.delayed(const Duration(seconds: 2), () async {
          MyLogger.e("Delayed call - starting listenIOsStream");
          listenIOsStream();
        });
      } else {
        // Device already connected, start listening immediately
        MyLogger.e(
            "Device already connected, starting listenIOsStream immediately");
        listenIOsStream();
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
    MyLogger.e("Start  identifyInLoop");
    loopScan = Timer.periodic(const Duration(milliseconds: 1000), (timer) {
      _microSensysPlugin.identifyTag().then((value) {
        MyLogger.e("identifyInLoop OK: $value");
        loopScan?.cancel();
        handleRfId(rfidTag: value.toString());
      }).catchError((onError) {
        MyLogger.e("identifyInLoop ERROR: $onError");
      });
    });
  }

  void checkConnected({bool? showLog = false}) {
    _microSensysPlugin.checkConnected().then((value) {
      if (value != null) {
        binding.connected.value = value;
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
        binding.initialized.value = value;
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
    // Cancel existing subscription if any to avoid duplicates
    _iosTagsSubscription?.cancel();

    MyLogger.e("Starting listenIOsStream - listening for RFID tags");
    _iosTagsSubscription = _microSensysPlugin.listenTags().listen((event) {
      MyLogger.d("Received tag event: $event");
      if (event.toFormattedHex().isNotEmpty &&
          !event.toString().startsWith('MicroSensysPlugin')) {
        MyLogger.e("Valid tag detected: ${event.toFormattedHex()}");
        handleRfId(rfidTag: event.toFormattedHex());
      }
    }, onError: (error) {
      MyLogger.e("listenIOsStream error: $error");
    });
  }

  void disConnect({required bool showLog}) {
    _microSensysPlugin.disConnect();
    loopScan?.cancel();
  }

  mDispose() {
    binding.rfidCode.value = '';
    binding.connected.value = false;
    binding.initialized.value = false;
    loopScan?.cancel();
    disConnect(showLog: false);

    //ios
    _iosStatusSubscription?.cancel();
    _iosTagsSubscription?.cancel();
  }

  void onConnectedBluetoothName(String deviceName) {
    initReader(deviceName: deviceName);
    binding.iosDeviceName.value = deviceName;
    listenIOsStream();
    initReaderAndStartInLoop();
  }

  void initIOsMessageStatus() {
    _iosStatusSubscription =
        _microSensysPlugin.iosListenStatus().listen((event) {
      MyLogger.d("initIOsMessageStatus: ${event}");
      binding.iosDeviceStatusMsg.value = event;
    });
  }
}
