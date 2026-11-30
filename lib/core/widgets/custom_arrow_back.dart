import 'package:ecommerce_dash_board/core/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class CustomArrowBack extends StatelessWidget {
  const CustomArrowBack({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        context.pop();
      },
      child: Container(
        width: 50,
        height: 50,
        decoration: ShapeDecoration(
          color: context.colorScheme.surfaceContainer,
          shape: OvalBorder(
            side: BorderSide(
              color: context.colorScheme.outlineVariant,
              width: 2,
            ),
          ),
        ),
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Icon(
            Icons.arrow_back_ios_new,
            color: context.colorScheme.onSurfaceVariant,
          ),
        ),
      ),
    );
  }
}
