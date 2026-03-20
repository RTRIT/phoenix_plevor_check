import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:phoenix_plevor_check/model/equipment/complete/form_value.dart';
import 'package:phoenix_plevor_check/ui/component/component_button.dart';
import 'package:phoenix_plevor_check/utils/dialog/dialog_widget.dart';

class SingleChoiceDialog extends StatefulWidget {
  final String title;
  final List<FormValue> values;
  final String? selectedId;

  const SingleChoiceDialog({
    super.key,
    required this.title,
    required this.values,
    this.selectedId,
  });

  @override
  State<SingleChoiceDialog> createState() => _SingleChoiceDialogState();
}

class _SingleChoiceDialogState extends State<SingleChoiceDialog> {
  FormValue? _selected;

  @override
  void initState() {
    super.initState();
    if (widget.selectedId != null) {
      var foundItem = widget.values.firstWhereOrNull((element) => element.id == widget.selectedId);
      if (foundItem != null) {
        _selected = foundItem;
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return DialogWidget(
      title: widget.title,
      children: [
        Expanded(
          child: ListView.builder(
            itemCount: widget.values.length,
            itemBuilder: (context, index) {
              final item = widget.values[index];
              return RadioListTile(
                onChanged: (val) {
                  setState(() {
                    _selected = item;
                  });
                },
                title: Text(item.value ?? ''),
                value: item,
                groupValue: _selected,
              );
            },
          ),
        ),
        const SizedBox(height: 12),
        ComponentButton(
          text: 'K_65'.tr.toUpperCase(),
          isFullWidth: true,
          onTap: () => Get.back(result: _selected),
        ),
      ],
    );
  }
}
