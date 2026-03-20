import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:phoenix_plevor_check/data/repository/equipment_repository_impl.dart';
import 'package:phoenix_plevor_check/ui/screen/add_new_equipment/editing_data_equipment/widget/document_upload_dialog.dart';
import 'package:phoenix_plevor_check/ui/screen/equipment_detail/index/equipment_detail_controller.dart';
import 'package:phoenix_plevor_check/utils/dialog/confirm_dialog.dart';
import 'package:phoenix_plevor_check/utils/dialog/dialog_widget.dart';
import 'package:phoenix_plevor_check/model/equipment/document_model.dart';
import 'package:phoenix_plevor_check/ui/component/component_space.dart';
import 'package:phoenix_plevor_check/utils/extension/string_extension.dart';
import 'package:phoenix_plevor_check/utils/launcher/launch_utils.dart';
import 'package:phoenix_plevor_check/utils/loading/loading_utils.dart';
import 'package:phoenix_plevor_check/utils/styles/app_styles.dart';

class DocumentsDialog extends GetWidget<EquipmentDetailController> {
  const DocumentsDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return DialogWidget(
      title: 'K_43'.tr,
      children: [
        Gap(20.h),
        Obx(() {
          return ListView.separated(
            shrinkWrap: true,
            addAutomaticKeepAlives: true,
            physics: const NeverScrollableScrollPhysics(),
            itemBuilder: (ctx, index) {
              var item = controller.binding.documents[index];
              return DocumentItem(
                item: item,
                equipmentId: controller.equipmentId,
              );
            },
            separatorBuilder: (ctx, index) => const Divider(),
            itemCount: controller.binding.documents.length,
          );
        }),
      ],
    );
  }
}

class DocumentItem extends StatelessWidget {
  final String equipmentId;

  const DocumentItem({
    super.key,
    required this.item,
    required this.equipmentId,
  });

  final DocumentModel item;

  void deleteDocument(String id) {
    Get.dialog(
      ConfirmDialog(
        content: 'K_132'.hardCode(),
        title: null,
        onConfirm: () {
          Get.back();
          onDelete(id);
        },
      ),
    );
  }

  Future<void> onDelete(String id) async {
    LoadingUtils.showLoading();
    try {
      await EquipmentRepositoryImpl().deleteDocument(
        documentId: id,
      );
      await Get.find<EquipmentDetailController>().loadDocuments();
      LoadingUtils.hideLoading();
    } catch (e) {
      LoadingUtils.hideLoading();
      LoadingUtils.showError(e);
    }
  }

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
          InkWell(
            onTap: () {
              Get.back();
              Get.dialog(
                DocumentUploadDialog(
                  equipmentId: equipmentId,
                  type: item.name ?? '',
                ),
              );
            },
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  item.title ?? '',
                  style: AppStyles.getTextStyle(fontWeight: FontWeight.w600),
                ),
                const Icon(Icons.upload),
              ],
            ),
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
                  title: Text('${value?.name ?? ''} - ${value?.version ?? ''}'),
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
                  trailing: IconButton(
                    icon: const Icon(Icons.delete),
                    onPressed: () {
                      deleteDocument(value?.id ?? '');
                    },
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
