import 'package:ecommerce_dash_board/core/utils/app_colors.dart';
import 'package:ecommerce_dash_board/features/dashboard/presentation/cubits/sign_out_cubit/sign_out_cubit.dart';
import 'package:ecommerce_dash_board/features/dashboard/presentation/views/widgets/show_sign_out_dialog.dart';
import 'package:ecommerce_dash_board/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CustomSignOutButton extends StatelessWidget {
  const CustomSignOutButton({super.key});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      style: ElevatedButton.styleFrom(
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
          side: BorderSide(width: 2, color: context.colors.cancelled.border),
        ),
        backgroundColor: context.colors.cancelled.surface,
        foregroundColor: context.colors.cancelled.text,
      ),
      onPressed: () {
        showDialog(
          context: context,
          builder: (_) {
            var signOutCubit = context.read<SignOutCubit>();
            return BlocProvider.value(
              value: signOutCubit,
              child: ShowSignOutDialog(),
            );
          },
        );
      },
      label: FittedBox(
        fit: BoxFit.scaleDown,
        child: Text(
          LocaleKeys.dashboard_signOut.tr(context: context),
          style: Theme.of(context).textTheme.labelLarge?.copyWith(
            color: context.colors.cancelled.text,
          ),
        ),
      ),
      icon: FittedBox(
        fit: BoxFit.scaleDown,
        child: Icon(Icons.logout_outlined, size: 25),
      ),
    );
  }
}
