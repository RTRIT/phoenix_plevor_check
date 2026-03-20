import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:phoenix_plevor_check/data/repository/equipment_repository_impl.dart';
import 'package:phoenix_plevor_check/ui/component/component_button.dart';
import 'package:phoenix_plevor_check/ui/component/component_input.dart';
import 'package:phoenix_plevor_check/ui/screen/add_new_equipment/editing_data_equipment/widget/documents_dialog.dart';
import 'package:phoenix_plevor_check/ui/screen/equipment_detail/index/equipment_detail_controller.dart';
import 'package:phoenix_plevor_check/utils/dialog/dialog_widget.dart';
import 'package:phoenix_plevor_check/utils/extension/datetime_extension.dart';
import 'package:phoenix_plevor_check/utils/file_picker/file_utils.dart';
import 'package:phoenix_plevor_check/utils/loading/loading_utils.dart';

class DocumentUploadDialog extends StatefulWidget {
  final String equipmentId;
  final String type;

  const DocumentUploadDialog({
    super.key,
    required this.equipmentId,
    required this.type,
  });

  @override
  State<DocumentUploadDialog> createState() => _DocumentUploadDialogState();
}

class _DocumentUploadDialogState extends State<DocumentUploadDialog> {
  FilePickerResult? _filePickerResult;
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _versionController = TextEditingController();
  final TextEditingController _remarkController = TextEditingController();
  final TextEditingController _issuedOnController = TextEditingController();

  TableRow rowWidget(String title, Widget value) {
    return TableRow(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(vertical: 8.h),
          child: Text(
            title,
            style: Get.textTheme.bodyLarge,
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(vertical: 8.h),
          child: value,
        ),
      ],
    );
  }

  void uploadDocument() async {
    //check validation
    if (_filePickerResult == null) {
      LoadingUtils.showError('K_123'.tr);
      return;
    }
    if (_nameController.text.isEmpty) {
      LoadingUtils.showError('K_124'.tr);
      return;
    }
    LoadingUtils.showLoading();
    try {
      //upload document
      await EquipmentRepositoryImpl().uploadDocument(
        name: _nameController.text,
        version: _versionController.text,
        remark: _remarkController.text,
        filePath: _filePickerResult!.files.single.path ?? '',
        equipmentId: widget.equipmentId,
        issueDate: _issuedOnController.text,
        type: widget.type,
      );
      await Get.find<EquipmentDetailController>().loadDocuments();
      LoadingUtils.hideLoading();
      Get.back();
      Get.dialog(const DocumentsDialog());
    } catch (e) {
      LoadingUtils.hideLoading();
      LoadingUtils.showError(e);
    }
  }

  @override
  Widget build(BuildContext context) {
    return DialogWidget(
      title: 'K_43'.tr,
      isScrollable: true,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 16.h),
          child: Column(
            children: [
              Table(
                columnWidths: const {
                  0: FlexColumnWidth(1),
                  1: FlexColumnWidth(2.5),
                },
                children: [
                  rowWidget(
                    'K_125'.tr,
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ComponentButton(
                          text: 'K_126'.tr,
                          onTap: () async {
                            _filePickerResult =
                                await FilePickerUtils.pickSingleFile();
                            setState(() {});
                          },
                        ),
                        Gap(8.h),
                        Text(
                          _filePickerResult == null
                              ? 'K_127'.tr
                              : _filePickerResult!.files.single.name
                                  .split('/')
                                  .last,
                        ),
                      ],
                    ),
                  ),
                  rowWidget(
                    'K_17'.tr,
                    Column(
                      children: [
                        ComponentInput(
                          maxLines: 1,
                          controller: _nameController,
                        ),
                        Text(
                          'K_128'.tr,
                          style: Get.textTheme.bodySmall
                              ?.copyWith(color: Colors.black54),
                        ),
                      ],
                    ),
                  ),
                  rowWidget(
                    'K_131'.tr,
                    InkWell(
                      onTap: () async {
                        // show date picker
                        var date = await showDatePicker(
                          context: context,
                          firstDate: DateTime(2000),
                          lastDate: DateTime(DateTime.now().year + 100),
                          initialDate: DateTime.now(),
                        );
                        if (date != null) {
                          _versionController.text = date.toFormatString();
                        }
                      },
                      child: IgnorePointer(
                        child: Row(
                          children: [
                            Expanded(
                              child: ComponentInput(
                                maxLines: 1,
                                controller: _versionController,
                              ),
                            ),
                            Gap(8.w),
                            Icon(Icons.calendar_month,
                                color: Get.theme.colorScheme.primary),
                          ],
                        ),
                      ),
                    ),
                  ),
                  rowWidget(
                    'K_129'.tr,
                    ComponentInput(
                      maxLines: 3,
                      controller: _remarkController,
                      keyboardType: TextInputType.multiline,
                    ),
                  ),
                  rowWidget(
                    'K_130'.tr,
                    InkWell(
                      onTap: () async {
                        //date picker
                        var date = await showDatePicker(
                          context: context,
                          firstDate: DateTime(2000),
                          lastDate: DateTime(DateTime.now().year + 100),
                        );

                        if (date != null) {
                          _issuedOnController.text = date.toFormatString();
                        }
                      },
                      child: IgnorePointer(
                        child: ComponentInput(
                          maxLines: 1,
                          controller: _issuedOnController,
                          keyboardType: TextInputType.datetime,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              Gap(16.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  ComponentButton(
                    text: 'K_71'.tr,
                    onTap: () {
                      uploadDocument();
                    },
                  ),
                ],
              ),
            ],
          ),
        )
      ],
    );
  }
}
