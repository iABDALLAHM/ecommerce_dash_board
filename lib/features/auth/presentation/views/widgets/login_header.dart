import 'package:ecommerce_dash_board/core/utils/app_colors.dart';
import 'package:ecommerce_dash_board/core/utils/app_styles.dart';
import 'package:ecommerce_dash_board/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class LoginHeader extends StatelessWidget {
  const LoginHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: context.colors.primarySurface,
            border: Border.all(width: 1, color: context.colors.primaryBorder),
            borderRadius: BorderRadius.circular(18),
          ),
          child: Icon(
            Icons.security_outlined,
            color: context.colorScheme.primary,
          ),
        ),
        const SizedBox(height: 14),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
          decoration: BoxDecoration(
            color: context.colors.primarySurface,
            border: Border.all(width: 1, color: context.colors.primaryBorder),
            borderRadius: BorderRadius.circular(18),
          ),
          child: Text(
            LocaleKeys.login_adminPortal.tr(context: context),
            style: AppStyles.textStyle13Bold.copyWith(
              color: context.colorScheme.onPrimaryContainer,
            ),
          ),
        ),
        const SizedBox(height: 11),
        Text(
          LocaleKeys.login_title.tr(),
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: context.colorScheme.onSurface,
          ),
        ),
        const SizedBox(height: 11),
        Text(
          LocaleKeys.login_subtitle.tr(),
          style: TextStyle(
            fontSize: 13,
            color: context.colorScheme.onSurfaceVariant,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
