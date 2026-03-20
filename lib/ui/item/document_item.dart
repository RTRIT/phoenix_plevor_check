import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:phoenix_plevor_check/model/equipment/document_model.dart';
import 'package:phoenix_plevor_check/ui/component/component_space.dart';
import 'package:phoenix_plevor_check/utils/launcher/launch_utils.dart';
import 'package:phoenix_plevor_check/utils/styles/app_styles.dart';

class DocumentItem extends StatelessWidget {
  const DocumentItem({super.key, required this.item});

  final DocumentModel item;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(8.h),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(4.r),
        color: Get.theme.colorScheme.primaryContainer,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            item.title ?? '',
            style: AppStyles.getTextStyle(fontWeight: FontWeight.w600),
          ),
          ComponentSpace(8.h),
          ListView.separated(
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            itemCount: item.value?.length ?? 0,
            itemBuilder: (c, i) {
              var value = item.value?.elementAt(i);
              return Container(
                color: Get.theme.colorScheme.secondaryContainer,
                child: ListTile(
                  onTap: () {
                    LauncherUtils.launchURL('${value?.url}');
                  },
                  leading: value?.getFileTypeIcon(),
                  title: Text('${value?.name ?? ''} - ${value?.version}'),
                  subtitle: Row(
                    children: [
                      Text(
                        '${'K_45'.tr}: ',
                        style:
                            AppStyles.getTextStyle(fontWeight: FontWeight.w500),
                      ),
                      Text(
                        value?.visibility ?? '',
                        style: AppStyles.getTextStyle(
                            fontWeight: FontWeight.normal),
                      ),
                    ],
                  ),
                ),
              );
            },
            separatorBuilder: (c, i) {
              return ComponentSpace(4.h);
            },
          ),
        ],
      ),
    );
  }
}
