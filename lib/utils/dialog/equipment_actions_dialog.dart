import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:phoenix_plevor_check/model/equipment/action_model.dart';
import 'package:phoenix_plevor_check/model/equipment/equipment_detail_model.dart';
import 'package:phoenix_plevor_check/ui/component/component_button.dart';
import 'package:phoenix_plevor_check/ui/screen/equipment_detail/index/equipment_detail_controller.dart';
import 'package:phoenix_plevor_check/utils/dialog/assign_rfid_dialog/assign_rfid_dialog.dart';
import 'package:phoenix_plevor_check/utils/dialog/confirm_dialog.dart';
import 'package:phoenix_plevor_check/utils/dialog/select_operator_dialog_v2/select_operator_dialog_v2.dart';
import 'package:phoenix_plevor_check/utils/extension/string_extension.dart';

class EquipmentActionsDialog extends GetWidget<EquipmentDetailController> {
  final EquipmentDetailModel equipmentModel;

  const EquipmentActionsDialog({super.key, required this.equipmentModel});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: Padding(
        padding: EdgeInsets.all(8.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'K_39'.tr,
              style: Get.textTheme.titleLarge
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
            Gap(8.h),
            equipmentModel.archived == true
                ? buildListTileItem(
                    context: context,
                    title: 'K_136'.hardCode(),
                    onTap: () {
                      Get.back();
                      Get.dialog(
                        ConfirmDialog(
                          title: 'K_136'.hardCode(),
                          content: 'K_137'.hardCode(),
                          onConfirm: () {
                            Get.back();
                            controller.reactiveEquipment();
                          },
                        ),
                      );
                    },
                  )
                : Flexible(
                    child: ListView.builder(
                      shrinkWrap: true,
                      padding: EdgeInsets.zero,
                      itemCount: equipmentModel.action?.length ?? 0,
                      itemBuilder: (ctx, index) {
                        var action = equipmentModel.action?[index];
                        return buildItem(context, action ?? ActionModel());
                      },
                    ),
                  ),
            ComponentButton(
              text: 'K_38'.tr,
              onTap: () {
                Get.back();
              },
            ),
          ],
        ),
      ),
    );
  }

  Column buildListTileItem({
    required BuildContext context,
    required String title,
    VoidCallback? onTap,
  }) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ListTile(
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.r)),
          tileColor: Theme.of(context).secondaryHeaderColor,
          title: Text(title),
          onTap: onTap,
        ),
        Gap(8.h),
      ],
    );
  }

  Widget buildItem(BuildContext context, ActionModel actionModel) {
    switch (actionModel.name) {
      case 'takeback':
        return takeBackAction(context, actionModel);
      case 'handout':
        return handOutAction(context, actionModel);
      case 'adjustoperator':
        return adjustOperatorAction(context, actionModel);
      case 'adjustoperatorrecognition':
        return adjustOperatorRegAction(context, actionModel);
      case 'adjustlocation':
        return adjustLocationAction(context, actionModel);
      case 'showlist':
        return showList(context, actionModel);
      case 'addnote':
        return addNote(context, actionModel);
      case 'instantrepair':
        return instantRepairAction(context, actionModel);
      case 'warantyrepair':
        return warrantyRepairAction(context, actionModel);
      case 'regularrepair':
        return regularRepairAction(context, actionModel);
      case 'delete':
        return deleteAction(context, actionModel);
      case 'adjustcategory':
        return adjustCategory(context, actionModel);
      case 'assignrfid':
        return assignRFID(context, actionModel);
      default:
        return const SizedBox();
    }
  }

  Widget takeBackAction(BuildContext context, ActionModel actionModel) {
    return buildListTileItem(
      context: context,
      title: actionModel.title ?? '',
      onTap: () {
        Get.back();
        Get.dialog(
          ConfirmDialog(
            title: actionModel.title ?? '',
            content: 'K_76'.tr,
            onConfirm: () {
              Get.back();
              controller.takeBackEquipment();
            },
          ),
        );
      },
    );
  }

  Widget handOutAction(BuildContext context, ActionModel actionModel) {
    return buildListTileItem(
      context: context,
      title: actionModel.title ?? '',
      onTap: () {
        Get.back();
        controller.handOutEquipment();
      },
    );
  }

  Widget adjustLocationAction(BuildContext context, ActionModel actionModel) {
    return buildListTileItem(
      context: context,
      title: actionModel.title ?? '',
      onTap: () {
        Get.back();
        controller.adjustLocation();
      },
    );
  }

  Widget showList(BuildContext context, ActionModel actionModel) {
    return buildListTileItem(
      context: context,
      title: actionModel.title ?? '',
      onTap: () {
        Get.back();
        controller.showOperatorEquipments();
      },
    );
  }

  Widget addNote(BuildContext context, ActionModel actionModel) {
    return buildListTileItem(
      context: context,
      title: actionModel.title ?? '',
      onTap: () {
        Get.back();
        controller.addNote();
      },
    );
  }

  Widget instantRepairAction(BuildContext context, ActionModel actionModel) {
    return buildListTileItem(
      context: context,
      title: actionModel.title ?? '',
      onTap: () {
        Get.back();
        Get.dialog(
          ConfirmDialog(
            title: actionModel.title ?? '',
            content: 'K_95'.tr,
            onConfirm: () {
              Get.back();
              controller.instantRepair();
            },
          ),
        );
      },
    );
  }

  Widget warrantyRepairAction(BuildContext context, ActionModel actionModel) {
    return buildListTileItem(
      context: context,
      title: actionModel.title ?? '',
      onTap: () {
        Get.back();
        controller.selectPositionForWarrantyRepair(
            title: actionModel.title ?? '');
      },
    );
  }

  Widget regularRepairAction(BuildContext context, ActionModel actionModel) {
    return buildListTileItem(
      context: context,
      title: actionModel.title ?? '',
      onTap: () {
        Get.back();
        controller.selectPositionForRegularRepair(
            title: actionModel.title ?? '');
      },
    );
  }

  Widget deleteAction(BuildContext context, ActionModel actionModel) {
    return buildListTileItem(
      context: context,
      title: actionModel.title ?? '',
      onTap: () {
        Get.back();
        controller.delete(title: actionModel.title ?? '');
      },
    );
  }

  Widget adjustCategory(BuildContext context, ActionModel actionModel) {
    return buildListTileItem(
      context: context,
      title: actionModel.title ?? '',
      onTap: () {
        controller.onAdjustCategory();
      },
    );
  }

  Widget adjustOperatorAction(BuildContext context, ActionModel actionModel) {
    return buildListTileItem(
      context: context,
      title: actionModel.title ?? '',
      onTap: () {
        Get.back();
        Get.dialog(
          SelectOperatorDialogV2(
            onSelected: (operatorId, operatorType) {
              Get.back();
              controller.adjustOperator(
                  operatorId: operatorId, operatorType: operatorType);
            },
          ),
        );
      },
    );
  }

  Widget adjustOperatorRegAction(
      BuildContext context, ActionModel actionModel) {
    return buildListTileItem(
      context: context,
      title: actionModel.title ?? '',
      onTap: () {
        Get.back();
        Get.dialog(
          SelectOperatorDialogV2(
            onSelected: (operatorId, operatorType) {
              Get.back();
              controller.adjustOperatorRecognition(
                  operatorId: operatorId, operatorType: operatorType);
            },
          ),
        );
      },
    );
  }

  Widget assignRFID(BuildContext context, ActionModel actionModel) {
    return buildListTileItem(
      context: context,
      title: actionModel.title ?? '',
      onTap: () {
        Get.back();
        Get.dialog(
          AssignRFIDDialog(
            equipmentId: actionModel.id ?? '',
            title: actionModel.title ?? '',
          ),
        );
      },
    );
  }
}
