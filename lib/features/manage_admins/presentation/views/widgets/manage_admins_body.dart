import 'package:ecommerce_dash_board/core/utils/app_routes.dart';
import 'package:ecommerce_dash_board/features/manage_admins/presentation/cubits/admin_cubit/admin_cubit.dart';
import 'package:ecommerce_dash_board/features/manage_admins/presentation/cubits/admin_cubit/admin_state.dart';
import 'package:ecommerce_dash_board/features/manage_admins/presentation/views/widgets/promote_user_by_email_card.dart';
import 'package:ecommerce_dash_board/features/manage_admins/presentation/views/widgets/user_added_card.dart';
import 'package:ecommerce_dash_board/features/manage_admins/presentation/views/widgets/user_already_admin_card.dart';
import 'package:ecommerce_dash_board/features/manage_admins/presentation/views/widgets/user_found_status_card.dart';
import 'package:ecommerce_dash_board/features/manage_admins/presentation/views/widgets/user_not_found_status_card.dart';
import 'package:ecommerce_dash_board/features/manage_admins/presentation/views/widgets/view_current_admins_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class ManageAdminsBody extends StatelessWidget {
  const ManageAdminsBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          PromoteUserByEmailCard(),
          const SizedBox(height: 16),
          ViewCurrentAdminsCard(
            onTap: () {
              context.push(AppRoutes.adminsPage);
            },
          ),
          const SizedBox(height: 24),

          BlocBuilder<AdminCubit, AdminState>(
            builder: (context, state) {
              if (state is AddNewAdminLoadingState) {
                return Center(child: CircularProgressIndicator());
              } else if (state is AddNewAdminSuccessState) {
                return UserAddedCard();
              }
              return SizedBox.shrink();
            },
          ),

          BlocBuilder<AdminCubit, AdminState>(
            builder: (context, state) {
              if (state is GetUserDataSuccessState) {
                return UserFoundStatusCard(userEntity: state.userEntity);
              } else if (state is GetUserDataFailureState) {
                return UserNotFoundStatusCard();
              } else if (state is UserAlreadyAdminState) {
                return UserAlreadyAdminCard();
              } else if (state is GetUserDataLoadingState) {
                return Center(child: CircularProgressIndicator());
              }
              return SizedBox();
            },
          ),
        ],
      ),
    );
  }
}
