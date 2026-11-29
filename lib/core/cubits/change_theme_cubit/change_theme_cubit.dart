import 'package:ecommerce_dash_board/core/cubits/change_theme_cubit/change_theme_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class ChangeThemeCubit extends Cubit<ChangeThemeState> {
  ChangeThemeCubit() : super(ChangeThemeState(currentTheme: ThemeMode.system));

  void toggoleTheme() {
    if (state.currentTheme == ThemeMode.light) {
      emit(ChangeThemeState(currentTheme: ThemeMode.dark));
    } else {
      emit(ChangeThemeState(currentTheme: ThemeMode.light));
    }
  }
}
