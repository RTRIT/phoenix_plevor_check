import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:phoenix_plevor_check/generated/assets.dart';
import 'package:phoenix_plevor_check/ui/component/component_button.dart';
import 'package:phoenix_plevor_check/ui/screen/rfid_scan/dialog/bluetooth_devices_dialog.dart';
import 'package:phoenix_plevor_check/utils/routes/app_navigators.dart';

import 'rfid_scan_controller.dart';

class RfidScanScreen extends GetWidget<RfidScanController> {
  const RfidScanScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        return false;
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text('RFID Scan'.tr),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () {
              controller.mDispose();
              Get.back();
            },
          ),
          actions: [
            Visibility(
              visible: Platform.isIOS,
              child: InkWell(
                child: Container(
                  margin: const EdgeInsets.all(8.0),
                  child: Icon(Icons.settings),
                ),
                onTap: () {
                  if (Platform.isAndroid) {
                    AppNavigators.gotoRfidConfig();
                  } else {
                    Get.bottomSheet(
                        BluetoothDevices(connectedBluetoothName: (deviceName) {
                      controller.onConnectedBluetoothName(deviceName);
                      Get.back();
                    }));
                  }
                },
              ),
            )
          ],
        ),
        body: Obx(() {
          if (Platform.isIOS) {
            return _buildForIOs(context);
          }
          return _buildForAndroid(context);
        }),
      ),
    );
  }

  Widget _buildForAndroid(BuildContext context) {
    return Container(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.all(24.w),
            margin: EdgeInsets.all(24.w),
            color: Theme.of(context).primaryColor.withOpacity(0.5),
            child: Column(
              children: [
                Row(
                  children: [
                    Text('Status: ',
                        style: TextStyle(
                          fontSize: 18.sp,
                        )),
                    Text(
                        controller.binding.connected.value
                            ? 'Connected'
                            : 'Not Connected',
                        style: TextStyle(
                            fontSize: 18.sp,
                            color: controller.binding.connected.value
                                ? Colors.red
                                : Colors.black)),
                  ],
                ),
              ],
            ),
          ),
          Container(
            width: Get.width,
            padding: EdgeInsets.all(24.w),
            margin: EdgeInsets.all(24.w),
            color: Theme.of(context).primaryColor.withOpacity(0.5),
            child: Column(
              children: [
                const Icon(Icons.bluetooth),
                const Text('Open Pen and press start button to scan RFID'),
                const Gap(32),
                Image.asset(
                  Assets.imageTutoPen1,
                  height: 120,
                ),
              ],
            ),
          ),
          Center(
            child: ComponentButton(
              onTap: () {
                controller.initReaderAndStartInLoop();
              },
              text: 'Start Scan RFID',
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildForIOs(BuildContext context) {
    return Container(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.all(24.w),
            margin: EdgeInsets.all(24.w),
            color: Theme.of(context).primaryColor.withOpacity(0.5),
            child: Column(
              children: [
                Row(
                  children: [
                    Text('Status: ',
                        style: TextStyle(
                          fontSize: 18.sp,
                        )),
                    Text(
                        controller.binding.iosConnected.isTrue
                            ? 'Connected'
                            : 'Not Connected',
                        style: TextStyle(
                            fontSize: 18.sp,
                            color: controller.binding.iosConnected.isTrue
                                ? Colors.red
                                : Colors.black)),
                  ],
                ),
              ],
            ),
          ),
          Container(
            width: Get.width,
            padding: EdgeInsets.all(24.w),
            margin: EdgeInsets.all(24.w),
            color: Theme.of(context).primaryColor.withOpacity(0.5),
            child: Column(
              children: [
                const Icon(Icons.bluetooth),
                const Text('Open Pen and press start button to scan RFID'),
                const Gap(32),
                Image.asset(
                  Assets.imageTutoPen1,
                  height: 120,
                ),
              ],
            ),
          ),
          Center(
            child: ComponentButton(
              onTap: () {
                controller.initReaderAndStartInLoop();
              },
              text: 'Start Scan RFID',
            ),
          ),
        ],
      ),
    );
  }

  Widget buildDebug() {
    return Container(
      padding: EdgeInsets.all(24.w),
      child: Center(
        child: Column(
          children: [
            Row(
              children: [
                Text('Initialized: ${controller.binding.initialized.value}',
                    style: TextStyle(fontSize: 18.sp)),
                const Icon(
                  Icons.minimize,
                  color: Colors.red,
                ),
                Text('Connected: ${controller.binding.connected.value}',
                    style: TextStyle(fontSize: 18.sp)),
                Text(
                    'iosDeviceStatusMsg: ${controller.binding.iosDeviceStatusMsg.value}',
                    style: TextStyle(fontSize: 18.sp)),
              ],
            ),
            Obx(() {
              return Text(
                  'iosDeviceStatusMsg: ${controller.binding.iosDeviceStatusMsg.value}',
                  style: TextStyle(fontSize: 18.sp));
            }),
            Text('RFID Code: ${controller.binding.rfidCode.value}',
                style: TextStyle(fontSize: 18.sp)),
            ComponentButton(
              onTap: () {
                controller.initReader();
              },
              text: 'Init Reader',
            ),
            ComponentButton(
              onTap: () {
                controller.initReaderAndStartInLoop();
              },
              text: 'initReaderAndStartInLoop',
            ),
            Visibility(
              visible: false,
              child: ComponentButton(
                onTap: () {
                  Permission.bluetooth.request().then((value) {
                    print('Request Permisson1 OK: $value');
                  }).catchError((onError) {
                    print('Request Permisson1 Error: $onError');
                  });

                  Permission.bluetoothScan.request().then((value) {
                    print('Request Permisson2 OK: $value');
                  }).catchError((onError) {
                    print('Request Permisson2 Error: $onError');
                  });

                  Permission.bluetoothConnect.request().then((value) {
                    print('Request Permisson3 OK: $value');
                  }).catchError((onError) {
                    print('Request Permisson3 Error: $onError');
                  });

                  Permission.location.request().then((value) {
                    print('Request Permisson4: $value');
                  }).catchError((onError) {
                    print('Request Permisson4 Error: $onError');
                  });
                },
                text: 'Request permission',
              ),
            ),
            ComponentButton(
              onTap: () {
                controller.identifyTag();
                // controller.identifyInLoop();
              },
              text: 'Scan Tag',
            ),
            ComponentButton(
              onTap: () {
                controller.identifyInLoop();
                // controller.identifyInLoop();
              },
              text: 'Scan Tag in Loop',
            ),
            Visibility(
              visible: false,
              child: ComponentButton(
                onTap: () {
                  controller.clearTag();
                },
                text: 'Clear Tag',
              ),
            ),
            ComponentButton(
              onTap: () {
                controller.checkConnected(showLog: true);
                // controller.identifyInLoop();
              },
              text: 'Check connected',
            ),
            ComponentButton(
              onTap: () {
                controller.listenIOsStream();
                // controller.identifyInLoop();
              },
              text: 'Listen to the tags',
            ),
            ComponentButton(
              onTap: () {
                controller.disConnect(showLog: true);
                // controller.identifyInLoop();
              },
              text: 'DisConnect',
            ),
          ],
        ),
      ),
    );
  }
}
