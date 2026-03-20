import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:phoenix_plevor_check/model/equipment/complete/form_value.dart';
import 'package:phoenix_plevor_check/ui/component/component_button.dart';
import 'package:phoenix_plevor_check/utils/dialog/dialog_widget.dart';

class MultipleChoiceDialog extends StatefulWidget {
  final String title;
  final List<FormValue> values;
  final List<String>? selectedIds;

  const MultipleChoiceDialog({
    super.key,
    required this.title,
    required this.values,
    this.selectedIds,
  });

  @override
  State<MultipleChoiceDialog> createState() => _MultipleChoiceDialogState();
}

class _MultipleChoiceDialogState extends State<MultipleChoiceDialog> {
  List<FormValue> _selected = [];

  @override
  void initState() {
    super.initState();
    _selected = widget.values
        .where((element) => widget.selectedIds?.contains(element.id) ?? false)
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    bool hasNoData = widget.values.isEmpty ||
        (widget.values.length == 1 && widget.values.first.isEmptyValue());
    return DialogWidget(
      title: widget.title,
      children: [
        hasNoData
            ? Center(
                child: Text('K_117'.tr),
              )
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ListView.builder(
                    shrinkWrap: true,
                    itemCount: widget.values.length,
                    itemBuilder: (context, index) {
                      final item = widget.values[index];
                      return CheckboxListTile(
                        onChanged: (val) {
                          setState(() {
                            if (val != null && val) {
                              _selected.add(item);
                            } else {
                              _selected.remove(item);
                            }
                          });
                        },
                        title: Text(item.value ?? ''),
                        value: _selected.contains(item),
                      );
                    },
                  ),
                  const SizedBox(height: 12),
                  ComponentButton(
                    text: 'K_65'.tr.toUpperCase(),
                    isFullWidth: true,
                    onTap: () => Get.back(result: _selected),
                  ),
                ],
              ),
      ],
    );
  }
}
