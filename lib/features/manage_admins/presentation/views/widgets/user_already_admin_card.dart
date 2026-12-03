import 'package:ecommerce_dash_board/core/utils/app_colors.dart';
import 'package:ecommerce_dash_board/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class UserAlreadyAdminCard extends StatelessWidget {
  const UserAlreadyAdminCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: context.colors.pending.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: context.colors.pending.border),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: context.colors.pending.surface,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: context.colors.pending.border),
            ),
            child: Icon(
              Icons.warning_amber_rounded,
              color: context.colors.pending.text,
              size: 22,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    LocaleKeys.manageAdmins_adminsList_userAlreadyAdmin.tr(),
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      color: context.colors.pending.text,
                    ),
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
