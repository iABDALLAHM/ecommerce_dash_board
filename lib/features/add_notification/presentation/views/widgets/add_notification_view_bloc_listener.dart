import 'package:ecommerce_dash_board/core/function/show_snack_bar.dart';
import 'package:ecommerce_dash_board/features/add_notification/presentation/cubits/add_notification_cubit/add_notification_cubit.dart';
import 'package:ecommerce_dash_board/features/add_notification/presentation/cubits/add_notification_cubit/add_notification_state.dart';
import 'package:ecommerce_dash_board/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class AddNotificationViewBlocListener extends StatelessWidget {
  const AddNotificationViewBlocListener({super.key, required this.child});
  final Widget child;
  @override
  Widget build(BuildContext context) {
    return BlocListener<AddNotificationCubit, AddNotificationStates>(
      listener: (context, state) {
        if (state is SuccessAddNotificationState) {
          context.pop();
          showSnackBar(
            context,
            message: LocaleKeys.addNotification_messages_success.tr(),
          );
        }
      },
      child: child,
    );
  }
}
