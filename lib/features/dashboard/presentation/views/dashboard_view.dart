import 'package:ecommerce_dash_board/core/cubits/get_user_data_cubit/get_user_data_cubit.dart';
import 'package:ecommerce_dash_board/core/cubits/get_user_data_cubit/get_user_data_state.dart';
import 'package:ecommerce_dash_board/core/utils/app_colors.dart';
import 'package:ecommerce_dash_board/features/dashboard/presentation/views/widgets/custom_admin_image.dart';
import 'package:ecommerce_dash_board/core/widgets/custom_dark_mode_button.dart';
import 'package:ecommerce_dash_board/core/widgets/custom_language_button.dart';
import 'package:ecommerce_dash_board/features/dashboard/presentation/views/widgets/dashboard_body.dart';
import 'package:ecommerce_dash_board/features/dashboard/presentation/views/widgets/dashboard_view_bloc_provider.dart';
import 'package:ecommerce_dash_board/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';

class DashboardView extends StatelessWidget {
  const DashboardView({super.key});
  @override
  Widget build(BuildContext context) {
    return DashboardViewBlocProvider(
      child: Scaffold(
        backgroundColor: context.colorScheme.surface,
        appBar: buildDashboardViewAppBar(context: context),
        body: DashBoardBody(),
      ),
    );
  }

  AppBar buildDashboardViewAppBar({required BuildContext context}) => AppBar(
    backgroundColor: context.colorScheme.surface,
    actions: [
      CustomLanguageButton(),
      const SizedBox(width: 10),
      CustomDarkModeButton(),
    ],
    title: Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        CustomAdminImage(),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              BlocBuilder<GetUserDataCubit, GetUserDataState>(
                builder: (context, state) {
                  if (state is SuccessGetUserDataState) {
                    return Text(
                      maxLines: 1,
                      LocaleKeys.dashboard_welcomeBack.tr(
                        context: context,
                        namedArgs: {'name': state.userEntity.name},
                      ),
                      style: TextStyle(
                        overflow: TextOverflow.ellipsis,
                        fontSize: 12,
                        color: context.colors.textHint,
                      ),
                    );
                  }
                  return Skeletonizer(
                    child: Text(
                      LocaleKeys.dashboard_welcomeLoading.tr(),
                      style: TextStyle(
                        fontSize: 15,
                        color: context.colors.textHint,
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(height: 6),
              FittedBox(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Text(
                      LocaleKeys.dashboard_title.tr(),
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: context.colorScheme.onSurface,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                      decoration: ShapeDecoration(
                        color: context.colorScheme.primaryContainer,
                        shape: RoundedRectangleBorder(
                          side: BorderSide(color: context.colors.primaryBorder),
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                      child: Text(
                        LocaleKeys.dashboard_role.tr(context: context),
                        style: TextStyle(
                          color: context.colorScheme.primary,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}
