import 'package:flutter/material.dart';

class ComponentDivider extends StatelessWidget {
  const ComponentDivider({
    Key? key,
    this.thickness,
    this.color,
    this.height = 0,
  }) : super(key: key);

  final double? thickness;
  final Color? color;
  final double? height;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(height: height ?? 0),
        Divider(
            thickness: thickness ?? 0.3,
            color: color ?? Theme.of(context).colorScheme.outline),
        SizedBox(height: height),
      ],
    );
  }
}

class ComponentVerticalDivider extends StatelessWidget {
  const ComponentVerticalDivider({Key? key, this.thickness, this.color})
      : super(key: key);
  final double? thickness;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return VerticalDivider(
      thickness: thickness ?? 1,
      color: color ?? Theme.of(context).colorScheme.outline
    );
  }
}
