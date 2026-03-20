import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class ComponentSpace extends StatelessWidget {
  const ComponentSpace(this.mainAxisExtent, {super.key, this.crossAxisExtent});

  final double mainAxisExtent;
  final double? crossAxisExtent;

  @override
  Widget build(BuildContext context) {
    return Gap(
      mainAxisExtent,
      crossAxisExtent: crossAxisExtent,
    );
  }
}
