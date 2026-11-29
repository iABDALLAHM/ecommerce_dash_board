import 'package:ecommerce_dash_board/core/utils/app_colors.dart';
import 'package:flutter/material.dart';

class CustomDarkModeButton extends StatelessWidget {
  const CustomDarkModeButton({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {},
      child: Container(
        margin: EdgeInsetsDirectional.only(end: 5),
        padding: EdgeInsets.all(11),
        decoration: ShapeDecoration(
          color: context.colorScheme.surfaceContainer,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
            side: BorderSide(color: context.colorScheme.outlineVariant),
          ),
        ),
        child: Icon(
          Icons.dark_mode_rounded,
          color: context.colorScheme.onSurfaceVariant,
        ),
      ),
    );
  }
}
