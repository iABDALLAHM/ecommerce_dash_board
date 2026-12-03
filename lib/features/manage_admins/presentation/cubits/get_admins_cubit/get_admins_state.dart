import 'package:ecommerce_dash_board/features/manage_admins/domain/repositories/entities/admin_entity/admin_entity.dart';

abstract class GetAdminsState {}

final class GetAdminsInitialState extends GetAdminsState {}

final class GetAdminsSuccessState extends GetAdminsState {
  final List<AdminEntity> adminsList;

  GetAdminsSuccessState({required this.adminsList});
}

final class GetAdminsEmptyState extends GetAdminsState {}

final class GetAdminsFailureState extends GetAdminsState {
  final String errorMessage;

  GetAdminsFailureState({required this.errorMessage});
}

final class GetAdminsLoadingState extends GetAdminsState {}
