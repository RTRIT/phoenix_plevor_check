import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:phoenix_plevor_check/model/equipment_model.dart';
import 'package:phoenix_plevor_check/ui/component/app_cached_image_network.dart';
import 'package:phoenix_plevor_check/utils/enum/equipment_status.dart';
import 'package:phoenix_plevor_check/utils/styles/app_styles.dart';

class EquipmentListItem extends StatelessWidget {
  const EquipmentListItem({
    super.key,
    required this.item,
    this.status,
    required this.onTap,
  });

  final EquipmentModel item;
  final EquipmentStatus? status;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        onTap.call();
      },
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16.r),
            child: AppCachedNetworkImage(
              imageUrl: '${item.photo}',
              width: 48.w,
              height: 48.w,
              fit: BoxFit.fill,
            ),
          ),
          Gap(16.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: item.name ?? '',
                        style: AppStyles.getTextStyle(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      if (item.code != null || item.code != '')
                        TextSpan(
                          text: ' - ',
                          style: AppStyles.getTextStyle(
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      if (item.code != null || item.code != '')
                        TextSpan(
                          text: item.code ?? '',
                          style: AppStyles.getTextStyle(
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                    ],
                  ),
                ),
                Text(
                  item.equipmentItemOperator ?? '',
                  style: AppStyles.getTextStyle(
                    fontWeight: FontWeight.normal,
                  ),
                ),
                if (item.location != null || item.location != '')
                  Text(
                    item.location!,
                    style: AppStyles.getTextStyle(
                      fontWeight: FontWeight.normal,
                    ),
                  ),
              ],
            ),
          ),
          //a red circle widget
          Gap(4.w),
          Container(
            width: 18.w,
            height: 18.h,
            decoration: BoxDecoration(
              color: status?.color,
              borderRadius: BorderRadius.circular(8.r),
            ),
          )
        ],
      ),
    );
  }
}
