import 'package:ecommerce_dash_board/core/utils/app_colors.dart';
import 'package:ecommerce_dash_board/core/utils/app_styles.dart';
import 'package:ecommerce_dash_board/core/widgets/custom_arrow_back.dart';
import 'package:ecommerce_dash_board/features/add_product/presentation/views/widgets/add_product_body.dart';
import 'package:ecommerce_dash_board/features/add_product/presentation/views/widgets/add_product_view_bloc_provider.dart';
import 'package:ecommerce_dash_board/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class AddProductView extends StatelessWidget {
  const AddProductView({super.key});

  @override
  Widget build(BuildContext context) {
    return AddProductViewBlocProvider(
      child: Scaffold(
        backgroundColor: context.colorScheme.surface,
        appBar: buildAddProductAppBar(context: context),
        body: SafeArea(child: AddProductBody()),
      ),
    );
  }

  AppBar buildAddProductAppBar({required BuildContext context}) => AppBar(
    centerTitle: true,
    leading: CustomArrowBack(),
    title: Text(
      LocaleKeys.addProduct_title.tr(),
      style: AppStyles.textStyle23Bold.copyWith(
        color: context.colorScheme.onSurface,
      ),
    ),
  );
}
