import 'package:ecommerce_dash_board/core/utils/app_colors.dart';
import 'package:ecommerce_dash_board/core/widgets/custom_arrow_back.dart';
import 'package:ecommerce_dash_board/features/manage_admins/presentation/views/widgets/manage_admin_view_bloc_provider.dart';
import 'package:ecommerce_dash_board/features/manage_admins/presentation/views/widgets/manage_admins_body.dart';
import 'package:ecommerce_dash_board/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class ManageAdminsView extends StatelessWidget {
  const ManageAdminsView({super.key});

  @override
  Widget build(BuildContext context) {
    return ManageAdminsViewBlocProvider(
      child: Scaffold(
        backgroundColor: context.colorScheme.surface,
        appBar: buildManageAdminsAppBar(context),
        body: ManageAdminsBody(),
      ),
    );
  }

  AppBar buildManageAdminsAppBar(BuildContext context) {
    return AppBar(
      leading: CustomArrowBack(),
      title: Text(
        LocaleKeys.manageAdmins_title.tr(),
        style: Theme.of(context).textTheme.titleMedium,
      ),
      centerTitle: true,
    );
  }
}
