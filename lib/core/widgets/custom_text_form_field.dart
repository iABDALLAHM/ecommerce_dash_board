import 'package:ecommerce_dash_board/core/utils/app_colors.dart';
import 'package:flutter/material.dart';

class CustomTextFormField extends StatelessWidget {
  const CustomTextFormField({
    super.key,
    required this.hintText,
    required this.onSaved,
    this.maxLines = 1,
    this.inputType = TextInputType.text,
    this.prefixIcon,
    this.controller,
  });

  final String hintText;
  final Function(String?) onSaved;
  final int maxLines;
  final TextInputType inputType;
  final Widget? prefixIcon;
  final TextEditingController? controller;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      style: Theme.of(context).textTheme.labelLarge,
      textInputAction: TextInputAction.next,
      keyboardType: inputType,
      maxLines: maxLines,
      onSaved: onSaved,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "";
        }
        return null;
      },
      decoration: InputDecoration(
        contentPadding: EdgeInsets.all(15),
        hintMaxLines: 1,
        prefixIcon: prefixIcon,
        errorStyle: TextStyle(fontSize: 0),
        filled: true,
        fillColor: context.colorScheme.surfaceContainerLowest,
        hintText: hintText,
        hintStyle: Theme.of(context).textTheme.labelMedium?.copyWith(
          color: context.colorScheme.onSurfaceVariant,
        ),
        border: buildOutlineInputBorder(
          color: context.colorScheme.outlineVariant,
        ),
        enabledBorder: buildOutlineInputBorder(
          color: context.colorScheme.outlineVariant,
        ),
        focusedBorder: buildOutlineInputBorder(
          color: context.colorScheme.outlineVariant,
        ),
        errorBorder: buildOutlineInputBorder(color: Colors.red),
        focusedErrorBorder: buildOutlineInputBorder(color: Colors.red),
      ),
    );
  }

  OutlineInputBorder buildOutlineInputBorder({required Color color}) =>
      OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: BorderSide(color: color, width: 1),
      );
}
