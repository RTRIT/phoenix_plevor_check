import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:phoenix_plevor_check/ui/component/component_button.dart';
import 'package:radio_group_v2/radio_group_v2.dart' as radio_group;
import 'rfid_config_controller.dart';

class RFIDConfigScreen extends StatelessWidget {
  const RFIDConfigScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<RFIDConfigController>();
    final binding = Get.find<RFIDConfigController>().binding;

    return Scaffold(
      appBar: AppBar(
        title: const Text('RFID Config'),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Frequency',
                    style: TextStyle(fontSize: 24),
                  ),
                  Gap(12.h),
                  radio_group.RadioGroup(
                    controller: controller.frequencyController,
                    orientation: radio_group.RadioGroupOrientation.horizontal,
                    values: binding.frequencies,
                    decoration: const radio_group.RadioGroupDecoration(
                      labelStyle: TextStyle(fontSize: 20),
                    ),
                    onChanged: (value) {
                      controller.onFrequencyChanged(value);
                    },
                  ),
                  Gap(20.h),
                  const Text(
                    'Communication Type',
                    style: TextStyle(fontSize: 24),
                  ),
                  Gap(12.h),
                  radio_group.RadioGroup(
                    controller: controller.communicationController,
                    orientation: radio_group.RadioGroupOrientation.horizontal,
                    values: binding.communicationTypes,
                    decoration: const radio_group.RadioGroupDecoration(
                      labelStyle: TextStyle(fontSize: 20),
                    ),
                    onChanged: (value) {
                      controller.onCommunicationChanged(value);
                    },
                  ),
                  Gap(20.h),
                  const Text(
                    'Scanning for RFID reader...',
                    style: TextStyle(fontSize: 20),
                  ),
                  Gap(12.h),
                  LinearProgressIndicator(
                    backgroundColor: Colors.grey,
                    valueColor: AlwaysStoppedAnimation<Color>(Colors.green),
                  ),
                ],
              ),
            ),
            ComponentButton(
              isFullWidth: true,
              text: 'SAVE & BACK',
              onTap: () {
                Get.back();
              },
            ),
          ],
        ),
      ),
    );
  }
}
