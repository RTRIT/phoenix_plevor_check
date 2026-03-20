import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:phoenix_plevor_check/model/equipment/complete/form_model.dart';
import 'package:phoenix_plevor_check/model/equipment/complete/form_value.dart';
import 'package:phoenix_plevor_check/ui/component/component_input.dart';
import 'package:phoenix_plevor_check/utils/dialog/complete_job_dialog/complete_job_dialog_controller.dart';

class FormItemWidget extends StatelessWidget {
  final int index;

  const FormItemWidget({super.key, required this.index});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<CompleteJobDialogController>();
    var item = controller.completeJobForm.value?.form?.elementAt(index) ?? FormModel();
    switch (item.formType) {
      case null:
        return Text(
          item.name ?? '',
          style: Get.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.bold),
        );
      case FormType.text:
        // return Text('TEXT NE ${item.type}');
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  item.name ?? '',
                  style: Get.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(height: 8),
            ComponentInput(
              maxLines: 3,
              keyboardType: TextInputType.multiline,
              label: item.name ?? '',
              controller: item.controller,
              onChanged: (value) {
                item.value?.first.value = value;
              },
            ),
          ],
        );
      case FormType.single:
        return SingleChoiceWidget(
          options: item.value ?? [],
          title: item.name ?? '',
          onChanged: (value) {
            if (value != null) {
              item.selected = [value];
            }
          },
        );
      case FormType.multiple:
        return MultipleChoiceWidget(
          options: item.value ?? [],
          title: item.name ?? '',
          selected: item.selected ?? [],
          onChanged: (value) {
            item.selected = value;
          },
        );
      case FormType.comment:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              item.name ?? '',
              style: Get.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            ComponentInput(
              label: item.name ?? '',
              maxLines: 3,
              keyboardType: TextInputType.multiline,
              controller: item.controller,
              onChanged: (value) {
                item.value?.first.value = value;
                print('item: ${item.toMap()}');
              },
            ),
          ],
        );
      default:
        return Text(
          item.name ?? '',
          style: Get.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.bold),
        );
    }
  }
}

class SingleChoiceWidget extends StatefulWidget {
  final String title;
  final List<FormValue> options;
  final int? selected;
  final Function(int?)? onChanged;

  const SingleChoiceWidget({
    super.key,
    required this.options,
    this.onChanged,
    required this.title,
    this.selected,
  });

  @override
  State<SingleChoiceWidget> createState() => _SingleChoiceWidgetState();
}

class _SingleChoiceWidgetState extends State<SingleChoiceWidget> {
  FormValue? _value;

  @override
  void initState() {
    super.initState();
    _value = widget.options.firstWhereOrNull((element) => element.id == widget.selected.toString());
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              widget.title,
              style: Get.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Column(
          children: widget.options
              .map((e) => RadioListTile<FormValue>(
                  title: Text(e.value ?? ''),
                  value: e,
                  groupValue: _value,
                  onChanged: (value) {
                    setState(() {
                      _value = value;
                    });
                    widget.onChanged?.call(int.tryParse(_value?.id ?? ''));
                  }))
              .toList(),
        ),
      ],
    );
  }
}

class MultipleChoiceWidget extends StatefulWidget {
  final String title;
  final List<FormValue> options;
  final List<int> selected;
  final Function(List<int>)? onChanged;

  const MultipleChoiceWidget({
    super.key,
    required this.options,
    this.onChanged,
    required this.title,
    required this.selected,
  });

  @override
  State<MultipleChoiceWidget> createState() => _MultipleChoiceWidgetState();
}

class _MultipleChoiceWidgetState extends State<MultipleChoiceWidget> {
  List<int> values = [];

  @override
  void initState() {
    super.initState();
    values = widget.selected;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              widget.title,
              style: Get.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Column(
          children: widget.options.map((e) {
            int? id = int.tryParse(e.id ?? '');
            return CheckboxListTile(
                title: Text(e.value ?? ''),
                value: values.contains(id),
                onChanged: (value) {
                  setState(() {
                    if (id != null) {
                      if (value == true) {
                        values.add(id);
                      } else {
                        values.remove(id);
                      }
                    }
                  });
                  widget.onChanged?.call(values);
                });
          }).toList(),
        ),
      ],
    );
  }
}
