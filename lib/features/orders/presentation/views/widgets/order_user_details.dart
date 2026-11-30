import 'package:ecommerce_dash_board/core/utils/app_colors.dart';
import 'package:ecommerce_dash_board/core/utils/app_styles.dart';
import 'package:ecommerce_dash_board/core/entities/user_entity/user_entity.dart';
import 'package:ecommerce_dash_board/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class OrderUserDetails extends StatelessWidget {
  const OrderUserDetails({super.key, required this.userEntity});

  final UserEntity userEntity;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: context.colorScheme.outlineVariant),
        color: context.colorScheme.surfaceContainer,
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: context.colorScheme.primaryContainer,
            radius: 30,
            child: CircleAvatar(
              backgroundColor: context.colorScheme.outlineVariant,
              radius: 28,
              child: ClipOval(
                child: Image.network(
                  userEntity.userImage,
                  width: 56,
                  height: 56,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) =>
                      Icon(Icons.person, color: context.colorScheme.primary),
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Flexible(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                FittedBox(
                  child: Text(
                    LocaleKeys.orders_user_orderFrom.tr(),
                    style: TextStyle(
                      fontSize: 11,
                      color: context.colors.textHint,
                    ),
                  ),
                ),
                FittedBox(
                  child: Row(
                    children: [
                      Text(
                        "${LocaleKeys.orders_user_name.tr()}: ",
                        style: AppStyles.textStyle13Bold.copyWith(
                          color: context.colorScheme.onSurface,
                        ),
                      ),
                      Text(
                        userEntity.name,
                        style: AppStyles.textStyle13Bold.copyWith(
                          color: context.colors.primaryDark,
                        ),
                      ),
                    ],
                  ),
                ),
                FittedBox(
                  child: Row(
                    children: [
                      Text(
                        "${LocaleKeys.common_email.tr()}: ",
                        style: TextStyle(
                          fontSize: 11,
                          color: context.colors.textHint,
                        ),
                      ),
                      Text(
                        userEntity.email,
                        style: TextStyle(
                          fontSize: 12,
                          color: context.colors.primaryDark,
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
}
