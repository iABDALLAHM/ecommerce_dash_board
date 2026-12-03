import 'package:ecommerce_dash_board/core/repositories/flutter_secure_storage_repository/secure_storage_repository.dart';
import 'package:ecommerce_dash_board/core/services/get_it_service/get_it_service.dart';
import 'package:ecommerce_dash_board/core/utils/app_colors.dart';
import 'package:ecommerce_dash_board/core/widgets/custom_arrow_back.dart';
import 'package:ecommerce_dash_board/features/manage_admins/domain/repositories/admins_repository/admins_repository.dart';
import 'package:ecommerce_dash_board/features/manage_admins/presentation/cubits/get_admins_cubit/get_admins_cubit.dart';
import 'package:ecommerce_dash_board/features/manage_admins/presentation/cubits/get_admins_cubit/get_admins_state.dart';
import 'package:ecommerce_dash_board/features/manage_admins/presentation/views/widgets/admin_badge.dart';
import 'package:ecommerce_dash_board/features/manage_admins/presentation/views/widgets/admins_body.dart';
import 'package:ecommerce_dash_board/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';

class AdminsView extends StatelessWidget {
  const AdminsView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => GetAdminsCubit(
        adminsRepository: getIt<AdminsRepository>(),
        secureStorageRepository: getIt<SecureStorageRepository>(),
      )..getAdmins(),
      child: Scaffold(
        backgroundColor: context.colorScheme.surface,
        appBar: buildAdminsViewAppBar(context: context),
        body: AdminsBody(),
      ),
    );
  }

  AppBar buildAdminsViewAppBar({required BuildContext context}) {
    return AppBar(
      actions: [
        BlocBuilder<GetAdminsCubit, GetAdminsState>(
          builder: (context, state) {
            if (state is GetAdminsSuccessState) {
              return AdminBadge(
                label: LocaleKeys.manageAdmins_adminsList_count.tr(
                  namedArgs: {'count': '${state.adminsList.length}'},
                ),
              );
            } else if (state is GetAdminsLoadingState) {
              return Skeletonizer(
                child: AdminBadge(
                  label: LocaleKeys.manageAdmins_adminsList_count.tr(
                    namedArgs: {'count': '3'},
                  ),
                ),
              );
            } else if (state is GetAdminsEmptyState) {
              return AdminBadge(
                label: LocaleKeys.manageAdmins_adminsList_count.tr(
                  namedArgs: {'count': '0'},
                ),
              );
            }
            return SizedBox();
          },
        ),
      ],
      centerTitle: true,
      leading: CustomArrowBack(),
      title: FittedBox(
        fit: BoxFit.scaleDown,
        child: Text(
          LocaleKeys.manageAdmins_adminsList_title.tr(),
          style: Theme.of(context).textTheme.titleMedium,
        ),
      ),
    );
  }
}
