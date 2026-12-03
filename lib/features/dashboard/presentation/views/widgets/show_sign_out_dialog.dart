import 'package:ecommerce_dash_board/core/utils/app_colors.dart';
import 'package:ecommerce_dash_board/features/dashboard/presentation/cubits/sign_out_cubit/sign_out_cubit.dart';
import 'package:ecommerce_dash_board/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class ShowSignOutDialog extends StatelessWidget {
  const ShowSignOutDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      contentPadding: EdgeInsets.symmetric(vertical: 24, horizontal: 24),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
        side: BorderSide(color: context.colorScheme.outlineVariant),
      ),
      backgroundColor: context.colorScheme.surfaceContainerLowest,
      content: SingleChildScrollView(
        child: Column(
          children: [
            Row(
              children: [
                GestureDetector(
                  onTap: () {
                    context.pop();
                  },
                  child: Container(
                    padding: EdgeInsets.all(5),
                    decoration: BoxDecoration(
                      color: context.colorScheme.surfaceContainer,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    alignment: AlignmentDirectional.centerEnd,
                    child: Icon(
                      Icons.close,
                      size: 30,
                      color: context.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Container(
              width: 60,
              height: 60,
              padding: EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: context.colors.primarySurface,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: context.colors.primaryBorder),
              ),
              child: Icon(
                Icons.logout_rounded,
                color: context.colorScheme.primary,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              LocaleKeys.dashboard_signOutDialog_title.tr(context: context),
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                color: context.colorScheme.onSurface,
              ),
            ),
            const SizedBox(height: 7),
            Text(
              maxLines: 2,
              textAlign: TextAlign.center,
              LocaleKeys.dashboard_signOutDialog_message.tr(),
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                overflow: TextOverflow.ellipsis,
                color: context.colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: SizedBox(
                    height: 50,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                        backgroundColor: context.colorScheme.primary,
                        foregroundColor: context.colorScheme.onPrimary,
                      ),
                      onPressed: () {
                        context.read<SignOutCubit>().signOut();
                      },
                      child: FittedBox(
                        child: Text(
                          LocaleKeys.common_confirm.tr(),
                          style: Theme.of(context).textTheme.labelLarge
                              ?.copyWith(color: context.colorScheme.onPrimary),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: SizedBox(
                    height: 50,
                    child: ElevatedButton(
                      onPressed: () {
                        context.pop();
                      },
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          side: BorderSide(
                            color: context.colorScheme.primary,
                            width: 2,
                          ),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        backgroundColor:
                            context.colorScheme.surfaceContainerLowest,
                        foregroundColor: context.colorScheme.primary,
                      ),
                      child: FittedBox(
                        child: Text(
                          LocaleKeys.dashboard_signOutDialog_decline.tr(),
                          style: Theme.of(context).textTheme.labelLarge
                              ?.copyWith(color: context.colorScheme.primary),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }
}
