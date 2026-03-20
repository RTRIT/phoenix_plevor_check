import 'dart:convert';

import 'package:brady_flutter_plugin/brady_flutter_plugin.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:phoenix_plevor_check/data_controller.dart';
import 'package:phoenix_plevor_check/model/equipment/qr_settings_model.dart';
import 'package:phoenix_plevor_check/utils/dialog/confirm_dialog.dart';
import 'package:phoenix_plevor_check/utils/dialog/dialog_widget.dart';
import 'package:phoenix_plevor_check/utils/extension/string_extension.dart';
import 'package:phoenix_plevor_check/utils/loading/loading_utils.dart';
import 'package:phoenix_plevor_check/utils/snackbar/snackbar_utils.dart';

class BradyPrinterDialog extends StatefulWidget {
  final String qrCode;
  final QRSetting qrSettings;

  const BradyPrinterDialog(
      {super.key, required this.qrCode, required this.qrSettings});

  @override
  State<BradyPrinterDialog> createState() => _BradyPrinterDialogState();
}

class _BradyPrinterDialogState extends State<BradyPrinterDialog> {
  final _bradyFlutterPlugin = BradyFlutterPlugin();
  final DataController _dataController = Get.find<DataController>();

  // Changed from List<String?> to Map<String, String> to match new API
  Map<String, String> printerMap = {};
  bool isLoading = true;
  String? lastConnectedPrinter;

  @override
  void initState() {
    super.initState();
    discover();
    lastConnectedPrinter = _dataController.connectedPrinter;
  }

  Future<void> discover() async {
    _bradyFlutterPlugin.startBlePrinterDiscovery();
    _bradyFlutterPlugin.startWifiPrinterDiscovery();
    await Future.delayed(const Duration(seconds: 2));
    // getPrinters() now returns Map<String, String> where value is "BLE" or "WiFi"
    printerMap = await _bradyFlutterPlugin.getPrinters();
    setState(() {
      isLoading = false;
    });
  }

  Future<void> connect({required String printer}) async {
    // connect() now takes (name, useBLE) instead of connectToPrinter(name)
    // Pass null to let the SDK pick the protocol automatically
    final connected = await _bradyFlutterPlugin.connect(printer, null);
    if (connected == true) {
      debugPrint("CONNECTED TO $printer");
      LoadingUtils.showMessage("${'K_148'.hardCode()} $printer");
    } else {
      SnackBarUtils.showSnackBar(
        title: "K_139".hardCode(),
        message: "K_140".hardCode(),
      );
      throw Exception('K_139'.hardCode());
    }
  }

  Future<void> setTemplate() async {
    // setTemplate(path) is replaced by setTemplateWithBase64(base64, isTemplate)
    final byteData = await rootBundle.load("assets/New Label 1.BWS");
    final bytes = byteData.buffer.asUint8List();
    await _bradyFlutterPlugin.setTemplateWithBase64(base64.encode(bytes), true);

    await Future.delayed(const Duration(seconds: 1));

    _bradyFlutterPlugin.setPlaceholderValue("BARCODE 1", widget.qrCode);
    _bradyFlutterPlugin.setPlaceholderValue(
        "topText", widget.qrSettings.topText ?? "PLEVO ID:");
    _bradyFlutterPlugin.setPlaceholderValue("middleText", widget.qrCode);
    _bradyFlutterPlugin.setPlaceholderValue(
        "bottomText", widget.qrSettings.bottomText ?? "PLEVO GmbH");

    await Future.delayed(const Duration(seconds: 1));

    // getTemplateDataNames() is now getTemplateData(), returns Map<String, String>
    final templateData = await _bradyFlutterPlugin.getTemplateData();
    debugPrint("templateData() -> ${templateData.toString()}");
    for (var key in templateData.keys) {
      debugPrint("getTemplateData() -> name: $key, type: ${templateData[key]}");
    }
  }

  Future<void> print() async {
    final printed = await _bradyFlutterPlugin.print(1, false, false, true);
    if (printed == true) {
      LoadingUtils.showMessage('K_141'.hardCode());
    } else {
      LoadingUtils.showMessage('K_142'.hardCode());
    }
  }

  Future<void> disconnect() async {
    final disconnected = await _bradyFlutterPlugin.disconnect();
    if (disconnected == true) {
      lastConnectedPrinter = null;
      _dataController.connectedPrinter = null;
      LoadingUtils.showMessage('K_149'.hardCode());
    } else {
      LoadingUtils.showMessage('K_150'.hardCode());
    }
  }

  Future<void> onPrint({required String printer}) async {
    Get.back();
    LoadingUtils.showLoading(status: 'K_146'.hardCode());
    try {
      if (lastConnectedPrinter == null || lastConnectedPrinter!.isEmpty) {
        await connect(printer: printer);
        lastConnectedPrinter = printer;
        _dataController.connectedPrinter = printer;
      } else if (!lastConnectedPrinter!.contains(printer) &&
          lastConnectedPrinter!.isNotEmpty) {
        await _bradyFlutterPlugin.disconnect();
        lastConnectedPrinter = null;
        _dataController.connectedPrinter = null;
        await connect(printer: printer);
        lastConnectedPrinter = printer;
        _dataController.connectedPrinter = printer;
      }
      await setTemplate();
      await print();
      LoadingUtils.hideLoading();
    } catch (e) {
      LoadingUtils.hideLoading();
      LoadingUtils.showError(e);
    }
  }

  @override
  Widget build(BuildContext context) {
    return DialogWidget(
      title: 'K_143'.hardCode(),
      children: [
        Gap(16.h),
        Align(
          alignment: Alignment.centerRight,
          child: OutlinedButton(
            onPressed: () async {
              setState(() {
                isLoading = true;
              });
              await discover();
            },
            child: Text('K_144'.hardCode()),
          ),
        ),
        Gap(16.h),
        if (isLoading)
          const Center(
            child: CircularProgressIndicator(),
          ),
        if (!isLoading)
          printerMap.isEmpty
              ? Center(
                  child: Text('K_145'.hardCode()),
                )
              : Column(
                  children: [
                    // Iterate over the map keys (printer names)
                    for (final printer in printerMap.keys)
                      Container(
                        color: Get.theme.colorScheme.secondaryContainer,
                        margin: EdgeInsets.symmetric(vertical: 8.h),
                        child: ListTile(
                          title: Text(printer),
                          // Show connection type (BLE or WiFi) as subtitle
                          subtitle: Text(printerMap[printer] ?? ''),
                          leading: const Icon(Icons.print),
                          trailing: IconButton(
                            icon: const Icon(Icons.close),
                            onPressed: () async {
                              await disconnect();
                            },
                          ),
                          onTap: () async {
                            Get.dialog(
                              ConfirmDialog(
                                title: 'K_143'.hardCode(),
                                content: 'K_151'.trParams({'printer': printer}),
                                onConfirm: () {
                                  onPrint(printer: printer);
                                },
                              ),
                            );
                          },
                        ),
                      ),
                  ],
                )
      ],
    );
  }
}
