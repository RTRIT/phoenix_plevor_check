import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_expandable_fab/flutter_expandable_fab.dart';
import 'package:get/get.dart';
import 'package:phoenix_plevor_check/data_controller.dart';
import 'package:phoenix_plevor_check/model/user_model.dart';
import 'package:phoenix_plevor_check/ui/screen/rfid_scan/rfid_scan_controller2.dart';
import 'package:phoenix_plevor_check/utils/loading/loading_utils.dart';
import 'package:phoenix_plevor_check/utils/routes/app_navigators.dart';

class CustomExpandableFab extends StatelessWidget {
  CustomExpandableFab({super.key});
  final _rfidController = Get.find<RfidScanController2>();

  @override
  Widget build(BuildContext context) {
    bool hasPermissionAdd = (Get.find<DataController>().user ?? UserModel())
            .equipmentPermission
            ?.c ==
        true;
    return ExpandableFab(
      openButtonBuilder: RotateFloatingActionButtonBuilder(
        child: const Icon(Icons.menu),
        backgroundColor: Theme.of(context).primaryColor,
        shape: const CircleBorder(),
      ),
      closeButtonBuilder: RotateFloatingActionButtonBuilder(
        child: const Icon(Icons.close),
        backgroundColor: Theme.of(context).primaryColor,
        shape: const CircleBorder(),
      ),
      children: [
        FloatingActionButton.small(
          onPressed: () {
            AppNavigators.gotoSearchEquipment();
          },
          heroTag: null,
          backgroundColor: Theme.of(context).primaryColor,
          child: const Icon(Icons.search),
        ),
        FloatingActionButton.small(
          onPressed: () {
            AppNavigators.gotoQrScan();
          },
          heroTag: null,
          backgroundColor: Theme.of(context).primaryColor,
          child: const Icon(Icons.qr_code),
        ),
        if (hasPermissionAdd)
          FloatingActionButton.small(
            onPressed: () {
              AppNavigators.gotoSelectCategory();
            },
            heroTag: null,
            backgroundColor: Theme.of(context).primaryColor,
            child: const Icon(Icons.add),
          ),
        if (Platform.isIOS)
          Obx(() {
            return FloatingActionButton.small(
              onPressed: () {
                if (_rfidController.iosConnected.isTrue) {
                  _rfidController.toggleIdentify();
                } else {
                  LoadingUtils.showError(
                      'Enable RFID Reader first!'); // FIXME: update translate
                }
              },
              heroTag: null,
              backgroundColor: _rfidController.isIdentifying.value
                  ? Theme.of(context).primaryColor
                  : Theme.of(context).dividerColor,
              child: _rfidController.iosConnected.isFalse
                  ? const Icon(Icons.bluetooth)
                  : _rfidController.isIdentifying.value
                      ? const Icon(Icons.toggle_on)
                      : const Icon(Icons.toggle_off_outlined),
            );
          }),
        if (Platform.isAndroid)
          Obx(() {
            return FloatingActionButton.small(
              onPressed: () {
                if (_rfidController.connected.isTrue) {
                  _rfidController.toggleIdentify();
                } else {
                  LoadingUtils.showError(
                      'Enable RFID Reader first!'); // FIXME: update translate
                }
              },
              heroTag: null,
              backgroundColor: _rfidController.isIdentifying.value
                  ? Theme.of(context).primaryColor
                  : Theme.of(context).dividerColor,
              child: _rfidController.connected.isFalse
                  ? const Icon(Icons.bluetooth)
                  : _rfidController.isIdentifying.value
                      ? const Icon(Icons.toggle_on)
                      : const Icon(Icons.toggle_off_outlined),
            );
          }),
      ],
    );
  }
}
