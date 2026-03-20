import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:phoenix_plevor_check/ui/component/component_button.dart';
import 'package:phoenix_plevor_check/ui/screen/equipment_detail/index/equipment_detail_controller.dart';
import 'package:phoenix_plevor_check/utils/dialog/confirm_dialog.dart';

import 'package:signature/signature.dart';

class EquipmentSigningScreen extends GetWidget<EquipmentDetailController> {
  const EquipmentSigningScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('K_62'.tr),
      ),
      body: Column(
        children: [
          const Gap(kTextTabBarHeight*2),
          SizedBox(
            width: double.infinity,
            height: 350,
            child: Stack(
              children: [
                Align(
                  alignment: Alignment.center,
                  child: Text(
                    'K_60'.tr,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 24.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ).animate(delay: const Duration(seconds: 1)).fadeOut(),
                ),
                SignatureComponent(
                  controller: controller.binding.signatureController,
                ),
              ],
            ),
          ),
          const Gap(kTextTabBarHeight),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Row(
              children: [
                Expanded(
                  child: ComponentButton(
                    isFullWidth: true,
                    isGrey: true,
                    text: 'K_59'.tr,
                    onTap: () {
                      Get.back();
                    },
                  ),
                ),
                Gap(16.w),
                Expanded(
                  child: ComponentButton(
                    isFullWidth: true,
                    text: 'K_58'.tr,
                    onTap: () async {
                      Get.dialog(
                        ConfirmDialog(
                          onConfirm: () async {
                            Get.back();
                            controller.executeHandout();
                          },
                          title: 'K_62'.tr,
                          content: 'K_63'.tr,
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class SignatureComponent extends StatelessWidget {
  final SignatureController controller;

  const SignatureComponent({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Signature(
          controller: controller,
          height: 300,
          width: double.infinity,
          backgroundColor: Colors.grey.shade300,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            IconButton(
              onPressed: () {
                controller.undo();
              },
              icon: const Icon(Icons.undo),
            ),
            IconButton(
              onPressed: () {
                controller.redo();
              },
              icon: const Icon(Icons.redo),
            ),
            IconButton(
              onPressed: () {
                controller.clear();
              },
              icon: const Icon(Icons.clear),
            ),
          ],
        ),
      ],
    );
  }
}
