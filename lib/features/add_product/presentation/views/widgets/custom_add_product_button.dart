import 'package:ecommerce_dash_board/core/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:ecommerce_dash_board/generated/locale_keys.g.dart';

class CustomAddProductButton extends StatelessWidget {
  const CustomAddProductButton({super.key, required this.onPressed});
  final Function() onPressed;
  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      style: ElevatedButton.styleFrom(
        backgroundColor: context.colorScheme.primary,
        foregroundColor: context.colorScheme.onPrimary,
      ),
      onPressed: onPressed,
      label: FittedBox(
        fit: BoxFit.scaleDown,

        child: Text(
          LocaleKeys.addProduct_addButton.tr(),
          style: Theme.of(context).textTheme.titleSmall?.copyWith(
            color: context.colorScheme.onPrimary,
          ),
        ),
      ),
      icon: FittedBox(
        fit: BoxFit.scaleDown,

        child: Icon(Icons.add_rounded, size: 25),
      ),
    );
  }
}
