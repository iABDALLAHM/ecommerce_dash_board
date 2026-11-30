import 'package:ecommerce_dash_board/core/cubits/change_theme_cubit/change_theme_cubit.dart';
import 'package:ecommerce_dash_board/core/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CustomDarkModeButton extends StatelessWidget {
  const CustomDarkModeButton({super.key});

  @override
  Widget build(BuildContext context) {
    var themeMode = context.read<ChangeThemeCubit>().state.currentTheme;
    return GestureDetector(
      onTap: () {
        context.read<ChangeThemeCubit>().toggoleTheme();
      },
      child: Container(
        width: 50,
        height: 50,
        margin: EdgeInsetsDirectional.only(end: 5),
        padding: EdgeInsets.all(11),
        decoration: ShapeDecoration(
          color: context.colorScheme.surfaceContainer,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
            side: BorderSide(color: context.colorScheme.outlineVariant),
          ),
        ),
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Icon(
            themeMode == ThemeMode.dark ? Icons.sunny : Icons.dark_mode_rounded,
            color: context.colorScheme.onSurfaceVariant,
          ),
        ),
      ),
    );
  }
}
