import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:phoenix_plevor_check/generated/assets.dart';
import 'package:phoenix_plevor_check/ui/component/component_button.dart';

class RfidConfigAndroidWidget extends StatelessWidget {
  const RfidConfigAndroidWidget({super.key, required this.connected, this.onTapStartIdentify, this.onCancelLoop});

  final bool connected;
  final VoidCallback? onTapStartIdentify;
  final VoidCallback? onCancelLoop;

  @override
  Widget build(BuildContext context) {
    return Column(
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
                  Text(connected ? 'Connected' : 'Not Connected',
                      style: TextStyle(fontSize: 18.sp, color: connected ? Colors.red : Colors.black)),
                ],
              ),
            ],
          ),
        ),
        Visibility(
          visible: false,
          child: Container(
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
        ),
        Visibility(
          visible: true,
          child: Center(
            child: ComponentButton(
              disable: connected,
              onTap: () {
                // controller.initReaderAndStartInLoop();
                onTapStartIdentify?.call();
              },
              text: 'Connect', // FIXME: translate
            ),
          ),
        ),
      ],
    );
  }
}
