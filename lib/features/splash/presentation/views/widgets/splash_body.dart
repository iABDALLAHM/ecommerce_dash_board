import 'package:ecommerce_dash_board/core/utils/app_colors.dart';
import 'package:ecommerce_dash_board/features/splash/presentation/cubits/splash_cubit/splash_cubit.dart';
import 'package:ecommerce_dash_board/features/splash/presentation/views/widgets/splash_body_bloc_listener.dart';
import 'package:ecommerce_dash_board/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SplashBody extends StatefulWidget {
  const SplashBody({super.key});

  @override
  State<SplashBody> createState() => _SplashBodyState();
}

class _SplashBodyState extends State<SplashBody> {
  @override
  void initState() {
    context.read<SplashCubit>().checkUserStates();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SplashBodyBlocListener(
      child: Padding(
        padding: EdgeInsetsGeometry.symmetric(horizontal: 20),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: EdgeInsets.all(30),
                decoration: BoxDecoration(
                  boxShadow: [
                    BoxShadow(
                      color: context.colors.primarySurface,
                      blurRadius: 100,
                      blurStyle: BlurStyle.normal,
                      spreadRadius: 40,
                    ),
                  ],
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: context.colors.primaryBorder),
                  color: context.colorScheme.surfaceContainerLowest,
                ),
                child: Icon(
                  Icons.security_outlined,
                  color: context.colorScheme.primary,
                  size: 30,
                ),
              ),
              const SizedBox(height: 20),
              FittedBox(
                fit: BoxFit.scaleDown,
          
                child: Text(
                  textAlign: TextAlign.center,
                  LocaleKeys.splash_title.tr(),
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: context.colorScheme.onSurface,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                decoration: BoxDecoration(
                  color: context.colors.primarySurface,
                  border: Border.all(
                    width: 2,
                    color: context.colors.primaryBorder,
                  ),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Text(
                  LocaleKeys.splash_adminPortal.tr(),
                  style: Theme.of(context).textTheme.labelLarge?.copyWith(
                    color: context.colorScheme.onPrimaryContainer,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
