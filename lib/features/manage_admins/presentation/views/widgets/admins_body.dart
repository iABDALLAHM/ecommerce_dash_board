import 'package:ecommerce_dash_board/core/utils/app_colors.dart';
import 'package:ecommerce_dash_board/features/manage_admins/presentation/cubits/get_admins_cubit/get_admins_cubit.dart';
import 'package:ecommerce_dash_board/features/manage_admins/presentation/cubits/get_admins_cubit/get_admins_state.dart';
import 'package:ecommerce_dash_board/features/manage_admins/presentation/views/widgets/admin_card.dart';
import 'package:ecommerce_dash_board/features/manage_admins/presentation/views/widgets/no_admins_card.dart';
import 'package:ecommerce_dash_board/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AdminsBody extends StatelessWidget {
  const AdminsBody({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = context.colorScheme;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      child: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(child: const SizedBox(height: 20)),
          SliverToBoxAdapter(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Flexible(
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      LocaleKeys.manageAdmins_adminsList_activeAccounts.tr(),
                      style: textTheme.labelLarge?.copyWith(
                        color: colorScheme.onSurface,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Flexible(
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      LocaleKeys.manageAdmins_adminsList_fullAccess.tr(),
                      style: textTheme.labelMedium?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          SliverToBoxAdapter(child: const SizedBox(height: 20)),
          BlocBuilder<GetAdminsCubit, GetAdminsState>(
            builder: (context, state) {
              if (state is GetAdminsSuccessState) {
                return SliverList.builder(
                  itemCount: state.adminsList.length,
                  itemBuilder: (context, index) {
                    return AdminCard(adminEntity: state.adminsList[index]);
                  },
                );
              } else if (state is GetAdminsFailureState) {
                return SliverToBoxAdapter(child: Text(state.errorMessage));
              } else if (state is GetAdminsLoadingState) {
                return SliverToBoxAdapter(
                  child: Center(child: CircularProgressIndicator()),
                );
              } else if (state is GetAdminsEmptyState) {
                return SliverToBoxAdapter(child: NoAdminsCard());
              }
              return SliverToBoxAdapter(child: SizedBox.shrink());
            },
          ),
          SliverToBoxAdapter(child: const SizedBox(height: 10)),
        ],
      ),
    );
  }
}
