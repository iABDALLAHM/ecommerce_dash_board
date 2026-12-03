import 'package:easy_localization/easy_localization.dart';
import 'package:ecommerce_dash_board/constants.dart';
import 'package:device_preview/device_preview.dart';
import 'package:ecommerce_dash_board/core/cubits/change_theme_cubit/change_theme_cubit.dart';
import 'package:ecommerce_dash_board/core/cubits/change_theme_cubit/change_theme_state.dart';
import 'package:ecommerce_dash_board/core/services/get_it_service/get_it_service.dart';
import 'package:ecommerce_dash_board/core/utils/app_routes.dart';
import 'package:ecommerce_dash_board/core/utils/app_styles.dart';
import 'package:ecommerce_dash_board/core/utils/app_theme.dart';
import 'package:ecommerce_dash_board/firebase_options.dart';
import 'package:ecommerce_dash_board/generated/codegen_loader.g.dart';
import 'package:ecommerce_dash_board/simple_bloc_observer.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  Bloc.observer = SimpleBlocObserver();
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  await Supabase.initialize(url: kSupabaseUrl, anonKey: kSupabaseApiKey);
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  initGetIt();
  // runApp(
  //   DevicePreview(
  //     enabled: true,
  //     builder: (context) => EasyLocalization(
  //       supportedLocales: [Locale("ar"), Locale("en")],
  //       path: 'assets/translations',
  //       fallbackLocale: Locale("ar"),
  //       assetLoader: CodegenLoader(),
  //       child: EcommerceDashboard(),
  //     ),
  //   ),
  // );
  runApp(
    EasyLocalization(
      supportedLocales: [Locale("ar"), Locale("en")],
      path: 'assets/translations',
      fallbackLocale: Locale("ar"),
      assetLoader: CodegenLoader(),
      child: EcommerceDashboard(),
    ),
  );
}

class EcommerceDashboard extends StatelessWidget {
  const EcommerceDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ChangeThemeCubit(),
      child: Builder(
        builder: (context) {
          return BlocBuilder<ChangeThemeCubit, ChangeThemeState>(
            builder: (context, state) {
              return MaterialApp.router(
                builder: (context, child) {
                  final double scaleFactor = getScaleFactor(
                    context: context,
                  ).clamp(0.8, 1.2);
                  final theme = Theme.of(context);
                  return Theme(
                    data: theme.copyWith(
                      textTheme: theme.textTheme.apply(
                        fontSizeFactor: scaleFactor,
                      ),
                    ),
                    child: child!,
                  );
                },
                theme: AppTheme.lightTheme,
                darkTheme: AppTheme.darkTheme,
                themeMode: state.currentTheme,
                routerConfig: AppRoutes.router,
                debugShowCheckedModeBanner: false,
                localizationsDelegates: context.localizationDelegates,
                supportedLocales: context.supportedLocales,
                locale: context.locale,
              );
            },
          );
        },
      ),
    );
  }
}
