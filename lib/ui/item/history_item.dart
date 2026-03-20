import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:phoenix_plevor_check/model/equipment/history_model.dart';
import 'package:phoenix_plevor_check/ui/component/component_space.dart';
import 'package:phoenix_plevor_check/utils/extension/datetime_extension.dart';
import 'package:phoenix_plevor_check/utils/launcher/launch_utils.dart';
import 'package:phoenix_plevor_check/utils/styles/app_styles.dart';

class HistoryItem extends StatelessWidget {
  const HistoryItem({super.key, required this.item});

  final HistoryModel item;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(8.h),
      decoration:
          BoxDecoration(borderRadius: BorderRadius.circular(4.r), color: Get.theme.colorScheme.primaryContainer),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  item.personName ?? '',
                  style: AppStyles.getTextStyle(fontWeight: FontWeight.bold),
                ),
              ),
              if (item.attachFile?.getUrl() != null)
                IconButton(
                  onPressed: () {
                    LauncherUtils.launchURL(item.attachFile?.getUrl() ?? '');
                  },
                  icon: const Icon(Icons.link),
                )
            ],
          ),
          ComponentSpace(4.h),
          Text(
            item.createdDate?.toFormatString() ?? '',
            style: AppStyles.getTextStyle(fontWeight: FontWeight.w600),
          ),
          ComponentSpace(4.h),
          Text(
            item.description ?? '',
            style: AppStyles.getTextStyle(fontWeight: FontWeight.normal),
          ),
        ],
      ),
    );
  }
}
