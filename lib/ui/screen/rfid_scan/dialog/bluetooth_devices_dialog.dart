import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_blue_plus/flutter_blue_plus.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:phoenix_plevor_check/ui/component/component_button.dart';
import 'package:phoenix_plevor_check/ui/screen/rfid_scan/dialog/extra.dart';
import 'package:phoenix_plevor_check/ui/screen/rfid_scan/dialog/scan_result_tile.dart';
import 'package:phoenix_plevor_check/utils/log/my_logger.dart';

class BluetoothDevices extends StatefulWidget {
  const BluetoothDevices({super.key, this.connectedBluetoothName});
  final Function(String)? connectedBluetoothName;

  @override
  State<BluetoothDevices> createState() => _BluetoothDevicesState();
}

class _BluetoothDevicesState extends State<BluetoothDevices> {
  List<ScanResult> _scanResults = [];
  late StreamSubscription<List<ScanResult>> _scanResultsSubscription;

  @override
  void initState() {
    super.initState();

    _scanResultsSubscription = FlutterBluePlus.scanResults.listen((results) {
      _scanResults = results;
      MyLogger.d("Scan Results: $_scanResults");
      if (mounted) {
        setState(() {});
      }
    }, onError: (e) {
      Get.showSnackbar(GetSnackBar(
        message: 'Scan Error: $e',
        duration: const Duration(seconds: 2),
        backgroundColor: Colors.red,
      ));
    });
  }

  @override
  void dispose() {
    _scanResultsSubscription.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
        constraints: BoxConstraints(
          minHeight: Get.height / 1,
        ),
        color: Colors.white,
        child: Column(
          children: [
            Gap(24.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ComponentButton(
                  onTap: onScanPressed,
                  text: 'Scan',
                ),
                Text(
                    'Bluetooth Devices ${_buildScanResultTiles(context).length}'),
              ],
            ),
            ListView(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              children: [
                ..._buildScanResultTiles(context),
              ],
            )
          ],
        ));
  }

  List<Widget> _buildScanResultTiles(BuildContext context) {
    return _scanResults
        .map(
          (r) => ScanResultTile(
            result: r,
            onTap: () => onConnectPressed(r.device),
          ),
        )
        .toList();
  }

  void onConnectPressed(BluetoothDevice device) {
    device.connectAndUpdateStream().catchError((e) {
      Get.showSnackbar(GetSnackBar(
        message: 'Connect Error: $e',
        duration: const Duration(seconds: 2),
        backgroundColor: Colors.red,
      ));
    }).then((value) {
      widget.connectedBluetoothName?.call(device.platformName);
    });
  }

  Future onScanPressed() async {
    MyLogger.d("SCANING");
    try {
      await FlutterBluePlus.startScan(
          timeout: const Duration(seconds: 15), withKeywords: ['iID']);
    } catch (e) {
      Get.showSnackbar(GetSnackBar(
        message: 'Start Scan Error: $e',
        duration: const Duration(seconds: 2),
        backgroundColor: Colors.red,
      ));
    }
    if (mounted) {
      setState(() {});
    }
  }
}
