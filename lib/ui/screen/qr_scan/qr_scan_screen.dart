import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:phoenix_plevor_check/ui/screen/qr_scan/qr_scan_controller.dart';

class QrScanScreen extends GetWidget<QrScanController> {
  const QrScanScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('K_101'.tr),
        actions: [
          IconButton(
            color: Colors.white,
            icon: ValueListenableBuilder(
              valueListenable: controller.binding.qrController,
              builder: (context, state, child) {
                switch (state.torchState) {
                  case TorchState.off:
                    return const Icon(Icons.flash_off, color: Colors.grey);
                  case TorchState.on:
                    return const Icon(Icons.flash_on, color: Colors.yellow);
                  case TorchState.auto:
                    return const Icon(Icons.flash_auto, color: Colors.white);
                  case TorchState.unavailable:
                    return const Icon(Icons.no_flash, color: Colors.grey);
                }
              },
            ),
            iconSize: 32.0,
            onPressed: () => controller.binding.qrController.toggleTorch(),
          ),
          IconButton(
            color: Colors.white,
            icon: ValueListenableBuilder(
              valueListenable: controller.binding.qrController,
              builder: (context, state, child) {
                switch (state.cameraDirection) {
                  case CameraFacing.front:
                    return const Icon(Icons.camera_front);
                  case CameraFacing.back:
                    return const Icon(Icons.camera_rear);
                  case CameraFacing.external:
                    return const Icon(Icons.camera_outdoor);
                  case CameraFacing.unknown:
                    return const Icon(Icons.camera, color: Colors.grey);
                }
              },
            ),
            iconSize: 32.0,
            onPressed: () => controller.binding.qrController.switchCamera(),
          ),
        ],
      ),
      body: MobileScanner(
        controller: controller.binding.qrController,
        onDetect: (capture) {
          final List<Barcode> barcodes = capture.barcodes;
          for (final barcode in barcodes) {
            controller.scanQrCode(qrCode: barcode.rawValue ?? '');
          }
        },
      ),
    );
  }
}
