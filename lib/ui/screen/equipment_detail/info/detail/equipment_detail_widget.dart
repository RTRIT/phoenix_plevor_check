import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:phoenix_plevor_check/model/equipment/equipment_detail_model.dart';
import 'package:phoenix_plevor_check/ui/component/app_cached_image_network.dart';
import 'package:phoenix_plevor_check/ui/component/component_button.dart';
import 'package:phoenix_plevor_check/ui/component/component_space.dart';
import 'package:phoenix_plevor_check/ui/item/detail_lable_info_item.dart';
import 'package:phoenix_plevor_check/utils/dialog/equipment_actions_dialog.dart';
import 'package:phoenix_plevor_check/utils/snackbar/snackbar_utils.dart';

class EquipmentDetailInfoWidget extends StatelessWidget {
  const EquipmentDetailInfoWidget({
    super.key,
    required this.model,
  });

  final EquipmentDetailModel? model;

  @override
  Widget build(BuildContext context) {
    if (model == null) {
      return const SizedBox.shrink();
    }
    return Container(
      color: Colors.grey[100],
      padding: EdgeInsets.all(8.w),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ComponentSpace(16.h),
            AppCachedNetworkImage(
              imageUrl: '${model?.photo?.isEmpty == true ? '' : model?.photo?.first.url}',
              fit: BoxFit.cover,
            ),
            Gap(16.h),
            Center(
              child: ComponentButton(
                text: 'K_39'.tr,
                onTap: () {
                  if (model != null) {
                    Get.dialog(
                      EquipmentActionsDialog(
                        equipmentModel: model!,
                      ),
                    );
                  }
                  if (model?.archived == true) {
                    SnackBarUtils.showSnackBar(
                      title: 'K_10'.tr,
                      message: 'K_134'.tr,
                    );
                  }
                },
              ),
            ),
            Gap(16.h),
            DetailLabelInfoItem(
              label: model?.labels?.name ?? '',
              value: model?.name,
              isBold: true,
            ),
            DetailLabelInfoItem(
              label: model?.labels?.code ?? '',
              value: model?.code,
              isBold: true,
            ),
            DetailLabelInfoItem(label: model?.labels?.category ?? '', value: model?.category?.map((e) => e).join(', ')),
            DetailLabelInfoItem(
                label: model?.labels?.manufacturer ?? '', value: model?.manufacturer?.map((e) => e.name).join(', ')),
            DetailLabelInfoItem(label: model?.labels?.type ?? '', value: model?.type),
            DetailLabelInfoItem(label: model?.labels?.serialNumber ?? '', value: model?.serialNumber),
            DetailLabelInfoItem(label: model?.labels?.yearConstr ?? '', value: model?.yearConstr),
            DetailLabelInfoItem(label: model?.labels?.description ?? '', value: model?.description),
            DetailLabelInfoItem(label: model?.labels?.rfid ?? '', value: model?.rfid),
            DetailLabelInfoItem(
                label: model?.labels?.caretaker ?? '', value: model?.caretaker?.map((e) => e.caretakerName).join(', ')),
            DetailLabelInfoItem(
                label: model?.labels?.operator ?? '', value: model?.operator?.map((e) => e.name).join(', ')),
            DetailLabelInfoItem(
                label: model?.labels?.linkedIo ?? '', value: model?.linkedIo?.map((e) => e.name).join('')),
            DetailLabelInfoItem(
                label: model?.labels?.linkedEquipment ?? '',
                value: model?.linkedEquipment?.map((e) => e.name).join(', ')),
            DetailLabelInfoItem(label: model?.labels?.code2 ?? '', value: model?.code2),
            DetailLabelInfoItem(label: model?.labels?.location ?? '', value: model?.location),
            const Gap(kToolbarHeight * 2),
          ],
        ),
      ),
    );
  }
}
