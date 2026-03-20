import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ComponentButton extends StatelessWidget {
  const ComponentButton({
    super.key,
    this.onTap,
    required this.text,
    this.isGrey = false,
    this.isFullWidth,
    this.backgroundColor,
    this.disable = false,
  });

  final Function? onTap;
  final String text;
  final bool? isGrey;
  final bool? isFullWidth;
  final Color? backgroundColor;
  final bool? disable;

  @override
  Widget build(BuildContext context) {
    return FilledButton(
      onPressed: () {
        if (!(disable == true)) {
          // onTap?.call();
        }
        onTap?.call();
      },
      style: FilledButton.styleFrom(
        backgroundColor: backgroundColor ?? ((isGrey == true || disable == true)  ? Theme.of(context).colorScheme.outline : Theme.of(context).colorScheme.primary),
        minimumSize: isFullWidth == true ? Size(double.infinity, 48.h) : null,
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 18.w),
        child: AutoSizeText(
          text,
          maxLines: 1,
          minFontSize: 8,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
