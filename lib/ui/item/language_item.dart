import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:phoenix_plevor_check/model/user_model.dart';

class LanguageItem extends StatelessWidget {
  const LanguageItem(
      {super.key,
      required this.item,
      required this.onTap,
      required this.selectedProperty});

  final AvailableLanguage item;
  final VoidCallback onTap;
  final String selectedProperty;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Radio<String>(
        value: item.languageCode ?? '',
        groupValue: selectedProperty,
        onChanged: (String? value) {
          if (value != null) {
            onTap.call();
          }
        },
      ),
      title: Text(item.name ?? '', style: Get.theme.textTheme.titleLarge),
      onTap: () {
        onTap.call();
      },
    );
  }
}
