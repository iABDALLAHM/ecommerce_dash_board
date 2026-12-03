import 'package:ecommerce_dash_board/core/entities/user_entity/user_entity.dart';

abstract class AdminState {}

final class AddNewAdminInitialState extends AdminState {}

final class AddNewAdminLoadingState extends AdminState {}

final class AddNewAdminSuccessState extends AdminState {}

final class AddNewAdminFailureState extends AdminState {
  final String errorMessage;

  AddNewAdminFailureState({required this.errorMessage});
}

final class GetUserDataLoadingState extends AdminState {}

final class CurrentAdminLoading extends AdminState {}

final class GetUserDataSuccessState extends AdminState {
  final UserEntity userEntity;

  GetUserDataSuccessState({required this.userEntity});
}

final class GetUserDataFailureState extends AdminState {
  final String errorMessage;

  GetUserDataFailureState({required this.errorMessage});
}

final class UserAlreadyAdminState extends AdminState {}
