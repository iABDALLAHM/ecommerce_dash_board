import 'dart:developer';

import 'package:ecommerce_dash_board/core/cubits/get_user_data_cubit/get_user_data_cubit.dart';
import 'package:ecommerce_dash_board/core/utils/app_colors.dart';
import 'package:ecommerce_dash_board/core/utils/app_routes.dart';
import 'package:ecommerce_dash_board/core/widgets/custom_progress_widget.dart';
import 'package:ecommerce_dash_board/features/dashboard/presentation/cubits/get_orders_cubit/get_orders_cubit.dart';
import 'package:ecommerce_dash_board/features/dashboard/presentation/cubits/get_orders_cubit/get_orders_states.dart';
import 'package:ecommerce_dash_board/features/dashboard/presentation/cubits/sign_out_cubit/sign_out_cubit.dart';
import 'package:ecommerce_dash_board/features/dashboard/presentation/cubits/sign_out_cubit/sign_out_states.dart';
import 'package:ecommerce_dash_board/features/dashboard/presentation/views/widgets/custom_action_card.dart';
import 'package:ecommerce_dash_board/features/dashboard/presentation/views/widgets/custom_sign_out_button.dart';
import 'package:ecommerce_dash_board/features/dashboard/presentation/views/widgets/dashboard_bloc_listener.dart';
import 'package:ecommerce_dash_board/features/dashboard/presentation/views/widgets/state_card.dart';
import 'package:ecommerce_dash_board/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:skeletonizer/skeletonizer.dart';

class DashBoardBody extends StatefulWidget {
  const DashBoardBody({super.key});

  @override
  State<DashBoardBody> createState() => _DashBoardBodyState();
}

class _DashBoardBodyState extends State<DashBoardBody> {
  @override
  void initState() {
    context.read<GetUserDataCubit>().getUserData();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    log(MediaQuery.of(context).size.width.toString());
    return DashboardBlocListener(
      child: BlocBuilder<SignOutCubit, SignOutStates>(
        builder: (context, state) {
          return CustomProgressWidget(
            state: state is SignOutLoadingState,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 16),
                    BlocBuilder<GetOrdersCubit, GetOrdersStates>(
                      builder: (context, state) {
                        if (state is GetOrdersSuccessState) {
                          return IntrinsicHeight(
                            child: Row(
                              children: [
                                Expanded(
                                  child: StateCard(
                                    onTap: () {
                                      if (state.todayOrders.isNotEmpty) {
                                        context.push(AppRoutes.orders);
                                      }
                                    },
                                    borderColor:
                                        context.colorScheme.primaryContainer,
                                    cardColor: context.colors.primarySurface,
                                    title: LocaleKeys.dashboard_todayOrders.tr(
                                      context: context,
                                    ),
                                    stateIcon: Icon(
                                      Icons.shopping_bag_outlined,
                                      color: context.colorScheme.primary,
                                    ),
                                    iconBackgroundColor:
                                        context.colorScheme.primaryContainer,
                                    subTitle: state.todayOrders.length
                                        .toString(),
                                  ),
                                ),
                                Expanded(
                                  child: StateCard(
                                    borderColor: context.colors.pending.border,
                                    cardColor: context.colors.pending.surface,
                                    title: LocaleKeys.dashboard_totalProducts
                                        .tr(),
                                    stateIcon: Icon(
                                      Icons.view_in_ar_outlined,
                                      color: context.colors.pending.text,
                                    ),
                                    iconBackgroundColor:
                                        context.colors.pending.border,
                                    subTitle: state.allOrders.length.toString(),
                                    onTap: () {},
                                  ),
                                ),
                              ],
                            ),
                          );
                        }
                        return Skeletonizer(
                          child: IntrinsicHeight(
                            child: Row(
                              children: [
                                Expanded(
                                  child: StateCard(
                                    borderColor:
                                        context.colorScheme.primaryContainer,
                                    cardColor: context.colors.primarySurface,
                                    title: LocaleKeys.dashboard_todayOrders
                                        .tr(),
                                    stateIcon: Icon(
                                      Icons.shopping_bag_outlined,
                                      color: context.colorScheme.primary,
                                    ),
                                    iconBackgroundColor:
                                        context.colorScheme.primaryContainer,
                                    subTitle: "",
                                    onTap: () {},
                                  ),
                                ),
                                Expanded(
                                  child: StateCard(
                                    borderColor: context.colors.pending.border,
                                    cardColor: context.colors.pending.surface,
                                    title: LocaleKeys.dashboard_totalProducts
                                        .tr(),
                                    stateIcon: Icon(
                                      Icons.view_in_ar_outlined,
                                      color: context.colors.pending.text,
                                    ),
                                    iconBackgroundColor:
                                        context.colors.pending.base,
                                    subTitle: "",
                                    onTap: () {},
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 20),
                    Text(
                      LocaleKeys.dashboard_actionsTitle.tr(),
                      style: Theme.of(context).textTheme.titleSmall,
                    ),
                    const SizedBox(height: 15),

                    CustomActionCard(
                      color: context.colorScheme.primaryContainer,
                      iconColor: context.colorScheme.primary,
                      title: LocaleKeys.dashboard_actions_addProduct.tr(),
                      subTitle: LocaleKeys
                          .dashboard_actions_addProductDescription
                          .tr(),
                      onTap: () {
                        context.push(AppRoutes.addProduct);
                      },
                      icon: Icons.add_rounded,
                    ),

                    const SizedBox(height: 10),

                    CustomActionCard(
                      color: context.colors.ordersIconBg,
                      iconColor: context.colors.shipped.text,
                      title: LocaleKeys.dashboard_actions_manageOrders.tr(),
                      subTitle: LocaleKeys
                          .dashboard_actions_manageOrdersDescription
                          .tr(context: context),
                      onTap: () {
                        context.push(AppRoutes.orders);
                      },
                      icon: Icons.assignment_outlined,
                    ),
                    const SizedBox(height: 10),

                    CustomActionCard(
                      color: context.colors.featuredIconBg,
                      iconColor: context.colors.pending.text,
                      title: LocaleKeys.dashboard_actions_featuredProducts.tr(),
                      subTitle: LocaleKeys
                          .dashboard_actions_featuredProductsDescription
                          .tr(),
                      onTap: () {
                        context.push(AppRoutes.addFeaturedProduct);
                      },
                      icon: Icons.star_rate_outlined,
                    ),
                    const SizedBox(height: 10),

                    CustomActionCard(
                      color: context.colors.notificationsIconBg,
                      iconColor: context.colors.notification.text,
                      title: LocaleKeys.dashboard_actions_sendNotification.tr(),
                      subTitle: LocaleKeys
                          .dashboard_actions_sendNotificationDescription
                          .tr(),
                      onTap: () {
                        context.push(AppRoutes.addNotification);
                      },
                      icon: Icons.campaign_outlined,
                    ),

                    const SizedBox(height: 10),

                    CustomActionCard(
                      color: context.colors.manageAdminsBg,
                      iconColor: context.colors.primaryDark,
                      title: LocaleKeys.dashboard_actions_manageAdmins.tr(),
                      subTitle: LocaleKeys
                          .dashboard_actions_manageAdminsDescription
                          .tr(),
                      onTap: () {
                        context.push(AppRoutes.manageAdmins);
                      },
                      icon: Icons.verified_user_outlined,
                    ),

                    const SizedBox(height: 20),

                    SizedBox(
                      height: 45,
                      width: double.infinity,
                      child: CustomSignOutButton(),
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
