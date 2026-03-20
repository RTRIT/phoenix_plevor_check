import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class ComponentInput extends StatefulWidget {
  const ComponentInput({
    super.key,
    this.controller,
    this.label,
    this.hint,
    this.nullable,
    this.obscureText,
    this.textInputAction,
    this.onSubmit,
    this.leading,
    this.trailing,
    this.maxLines = 1,
    this.autofillHints,
    this.keyboardType,
    this.onChanged,
    this.validator,
  });

  final TextEditingController? controller;
  final String? label;
  final String? hint;
  final bool? nullable;
  final bool? obscureText;
  final TextInputAction? textInputAction;
  final Function(String?)? onSubmit;
  final Widget? leading;
  final Widget? trailing;
  final int? maxLines;
  final Iterable<String>? autofillHints;
  final TextInputType? keyboardType;
  final Function(String?)? onChanged;
  final String? Function(String?)? validator;

  @override
  State<ComponentInput> createState() => _ComponentInputState();
}

class _ComponentInputState extends State<ComponentInput> {
  bool _passwordVisible = false;

  @override
  void initState() {
    super.initState();
    _passwordVisible = widget.obscureText ?? false;
  }

  @override
  Widget build(BuildContext context) {

    return TextFormField(
      controller: widget.controller,
      obscureText: _passwordVisible,
      keyboardType: widget.keyboardType,
      onChanged: (text) {
        widget.onChanged?.call(text);
      },
      decoration: InputDecoration(
        contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
        labelText: widget.label ?? '',
        hintText: widget.hint ?? '',
        suffixIcon: widget.trailing ??
            (widget.obscureText == true
                ? IconButton(
                    icon: Icon(
                      _passwordVisible ? Icons.visibility : Icons.visibility_off,
                      color: Theme.of(context).primaryColorDark,
                    ),
                    onPressed: () {
                      setState(() {
                        _passwordVisible = !_passwordVisible;
                      });
                    },
                  )
                : const SizedBox.shrink()),
        prefixIcon: widget.leading,
      ),

      autofillHints: widget.autofillHints,
      textInputAction: widget.textInputAction,
      onFieldSubmitted: widget.onSubmit,
      validator: (value) {
        if (widget.validator != null) {
          return widget.validator!(value);
        }
        if (widget.nullable == true) {
          return null;
        }
        if (value == null || value.isEmpty) {
          return 'K_7'.tr == 'K_7' ? 'Please fill in this field' : 'K_7'.tr;
        }
        return null;
      },
      maxLines: widget.maxLines,
    );
  }
}
