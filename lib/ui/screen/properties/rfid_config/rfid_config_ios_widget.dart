import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:phoenix_plevor_check/ui/component/component_button.dart';

class RfidConfigIosWidget extends StatelessWidget {
  const RfidConfigIosWidget({super.key, required this.connected, this.onTapStartIdentify,this.onCancelLoop});

  final bool connected;
  final VoidCallback? onTapStartIdentify;
  final VoidCallback? onCancelLoop;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: EdgeInsets.all(8.w),
          margin: EdgeInsets.all(8.w),
          // color: Theme.of(context).primaryColor.withOpacity(0.5),
          child: Column(
            children: [
              Row(
                children: [
                  Text('Status: ', //FIXME: CHECK TRANSLATION
                      style: TextStyle(
                        fontSize: 18.sp,
                      )),
                  Text(connected ? 'Connected' : 'Not Connected',//FIXME: CHECK TRANSLATION
                      style: TextStyle(fontSize: 18.sp, color: connected ? Colors.red : Colors.black)),
                ],
              ),
            ],
          ),
        ),
        Visibility(
          visible: false,
          child: Center(
            child: ComponentButton(
              disable: connected,
              onTap: () {
                onTapStartIdentify?.call();
              },
              text: 'Start Scan RFID', //FIXME: CHECK TRANSLATION
            ),
          ),
        ),
        Visibility(
          visible: false,
          child: Center(
            child: ComponentButton(
              disable: connected,
              onTap: () {
                onCancelLoop?.call();
              },
              text: 'CANCEL LOOP',//FIXME: CHECK TRANSLATION
            ),
          ),
        ),
      ],
    );
  }
}
