import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:phoenix_plevor_check/ui/component/component_text.dart';

class ComponentHeaderTitle extends StatelessWidget {
  const ComponentHeaderTitle({super.key, required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: Get.width,
      child: Center(
        child: ComponentTextView(
          text: text.toUpperCase(),
          style: Get.textTheme.titleLarge?.merge(
            const TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
