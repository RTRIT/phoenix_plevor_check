import 'package:flutter/material.dart';

class ComponentTextView extends StatelessWidget {
  const ComponentTextView({super.key, this.text, this.style});

  final String? text;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    return Text(
      text ?? '',
      style: style ?? const TextStyle(),
    );
  }
}
