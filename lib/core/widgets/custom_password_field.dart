import 'package:ecommerce_dash_board/core/utils/app_colors.dart';
import 'package:flutter/material.dart';

class CustomPasswordField extends StatefulWidget {
  const CustomPasswordField({super.key, this.onSaved});
  final Function(String?)? onSaved;
  @override
  State<CustomPasswordField> createState() => _CustomPasswordFieldState();
}

class _CustomPasswordFieldState extends State<CustomPasswordField> {
  bool isVisible = true;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      style: Theme.of(context).textTheme.labelLarge,
      textInputAction: TextInputAction.next,
      onSaved: widget.onSaved,
      obscureText: isVisible,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "";
        } else {
          return null;
        }
      },
      decoration: InputDecoration(
        contentPadding: EdgeInsets.all(15),
        errorStyle: TextStyle(fontSize: 0),
        filled: true,
        fillColor: context.colorScheme.surfaceContainerLowest,
        prefixIcon: Icon(
          Icons.lock,
          color: context.colorScheme.onSurfaceVariant,
        ),
        suffixIcon: GestureDetector(
          onTap: () {
            isVisible = !isVisible;
            setState(() {});
          },
          child: isVisible
              ? Icon(
                  Icons.visibility_off,
                  color: context.colorScheme.onSurfaceVariant,
                )
              : Icon(
                  Icons.remove_red_eye,
                  color: context.colorScheme.onSurfaceVariant,
                ),
        ),
        hintText: "••••••••",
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
        errorBorder: buildOutlineInputBorder(color: context.colorScheme.error),
        focusedErrorBorder: buildOutlineInputBorder(
          color: context.colorScheme.error,
        ),
      ),
    );
  }

  OutlineInputBorder buildOutlineInputBorder({required Color color}) =>
      OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: BorderSide(color: color, width: 1),
      );
}
