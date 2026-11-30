import 'package:easy_localization/easy_localization.dart';
import 'package:ecommerce_dash_board/core/utils/app_colors.dart';
import 'package:ecommerce_dash_board/core/utils/app_styles.dart';
import 'package:flutter/material.dart';

class CustomLanguageButton extends StatelessWidget {
  const CustomLanguageButton({super.key});

  @override
  Widget build(BuildContext context) {
    final isArabic = context.locale.languageCode == 'ar';
    return GestureDetector(
      onTap: () async {
        await context.setLocale(Locale(isArabic ? 'en' : 'ar'));
      },
      child: Container(
        width: 50,
        height: 50,
        padding: EdgeInsets.all(4),
        decoration: ShapeDecoration(
          color: context.colorScheme.surfaceContainer,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
            side: BorderSide(color: context.colorScheme.outlineVariant),
          ),
        ),
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            isArabic ? "EN" : "عربي",
            style: AppStyles.textStyle13Bold.copyWith(
              color: context.colorScheme.onSurfaceVariant,
            ),
          ),
        ),
      ),
    );
  }
}
