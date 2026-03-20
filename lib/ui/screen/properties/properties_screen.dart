import 'dart:io';

import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:phoenix_plevor_check/ui/item/language_item.dart';
import 'package:phoenix_plevor_check/ui/screen/properties/properties_controller.dart';
import 'package:phoenix_plevor_check/ui/screen/properties/rfid_config/rfid_config_android_widget.dart';
import 'package:phoenix_plevor_check/ui/screen/properties/rfid_config/rfid_config_ios_widget.dart';
import 'package:phoenix_plevor_check/ui/screen/rfid_scan/dialog/bluetooth_devices_dialog.dart';
import 'package:phoenix_plevor_check/ui/screen/rfid_scan/rfid_scan_controller2.dart';
import 'package:phoenix_plevor_check/ui/widget/setting_block_widget.dart';
import 'package:phoenix_plevor_check/utils/extension/string_extension.dart';
import 'package:phoenix_plevor_check/utils/routes/app_navigators.dart';

class PropertiesScreen extends GetWidget<PropertiesController> {
  PropertiesScreen({super.key});

  final RfidScanController2 rfidController = Get.find<RfidScanController2>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('K_87'.tr),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Language setting
            SettingBlockWidget(
              label: 'K_88'.tr,
              child: Obx(() {
                return MediaQuery.removePadding(
                  context: context,
                  removeTop: true,
                  removeLeft: true,
                  removeRight: true,
                  removeBottom: true,
                  child: ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemBuilder: (c, i) {
                      var item = controller.languages[i];
                      return Obx(() {
                        return LanguageItem(
                          item: item,
                          onTap: () {
                            controller.updateLanguage(item);
                          },
                          selectedProperty: controller.selectedProperty.value,
                        );
                      });
                    },
                    itemCount: controller.languages.length,
                  ),
                );
              }),
            ),
            SettingBlockWidget(
              label: 'K_89'.tr,
              child: Obx(() {
                return Text(
                  controller.appVersion.value,
                  style: Get.textTheme.titleMedium,
                );
              }),
            ),
            // Document, Installation, Username
            InkWell(
              onTap: () {
                controller.openDocument();
              },
              child: SettingBlockWidget(
                label: 'K_90'.tr,
                child: Text(
                  'K_91'.tr,
                  style: Get.textTheme.titleMedium,
                ),
              ),
            ),
            Obx(() {
              return SettingBlockWidget(
                label: 'K_92'.tr,
                child: Text(
                  controller.serverPath.value,
                  style: Get.textTheme.titleMedium,
                ),
              );
            }),
            Obx(() {
              return SettingBlockWidget(
                label: 'K_93'.tr,
                child: Text(
                  controller.user.value.username ?? '',
                  style: Get.textTheme.titleMedium,
                ),
              );
            }),
            if(Platform.isIOS)
            SettingBlockWidget(
                label: 'RFID Config'.tr, //FIXME: huu UPDATE TRANS
                icon: InkWell(
                  child: Icon(Icons.bluetooth_searching),
                  onTap: () {
                    if (Platform.isAndroid) {
                      AppNavigators.gotoRfidConfig();
                    } else {
                      Get.bottomSheet(BluetoothDevices(connectedBluetoothName: (deviceName) {
                        rfidController.onConnectedBluetoothName(deviceName);
                        Get.back();
                      }));
                    }
                  },
                ),
                child: Obx(() {
                  return RfidConfigIosWidget(
                    connected: rfidController.iosConnected.value,
                    onTapStartIdentify: () {
                      rfidController.initReaderAndStartInLoop();
                    },
                    onCancelLoop: () {
                      rfidController.cancelLoopIdentify();
                    },
                  );
                })
            ),

            if(Platform.isAndroid)
              SettingBlockWidget(
                  label: 'K_164'.hardCode(),
                  icon: Visibility(
                    visible: false,
                    child: InkWell(
                      child: const Icon(Icons.bluetooth_searching),
                      onTap: () {
                        if (Platform.isAndroid) {
                          AppNavigators.gotoRfidConfig();
                        } else {
                          Get.bottomSheet(BluetoothDevices(connectedBluetoothName: (deviceName) {
                            rfidController.onConnectedBluetoothName(deviceName);
                            Get.back();
                          }));
                        }
                      },
                    ),
                  ),
                  child: Obx(() {
                    return RfidConfigAndroidWidget(
                      connected: rfidController.connected.value,
                      onTapStartIdentify: () {
                        rfidController.initReader();
                      },
                      onCancelLoop: () {
                        rfidController.cancelLoopIdentify();
                      },
                    );
                  })
              ),
            //extra bottom space
            const Gap(kToolbarHeight),
          ],
        ),
      ),
    );
  }
}
