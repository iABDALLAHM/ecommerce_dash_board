import 'package:ecommerce_dash_board/core/utils/app_colors.dart';
import 'package:flutter/material.dart';

void showSnackBar(BuildContext context, {required String message}) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      duration: Duration(milliseconds: 450),
      elevation: 0,
      backgroundColor: context.colorScheme.primary,
      behavior: SnackBarBehavior.floating,
      content: Center(
        child: Text(
          message,
          style: Theme.of(context).textTheme.labelLarge?.copyWith(
            color: context.colorScheme.onPrimary,
          ),
        ),
      ),
    ),
  );
}
