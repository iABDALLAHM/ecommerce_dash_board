import 'package:ecommerce_dash_board/constants.dart';
import 'package:ecommerce_dash_board/core/repositories/flutter_secure_storage_repository/secure_storage_repository.dart';
import 'package:ecommerce_dash_board/features/manage_admins/domain/repositories/admins_repository/admins_repository.dart';
import 'package:ecommerce_dash_board/features/manage_admins/domain/repositories/entities/admin_entity/admin_entity.dart';
import 'package:ecommerce_dash_board/features/manage_admins/presentation/cubits/admin_cubit/admin_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class AdminCubit extends Cubit<AdminState> {
  AdminCubit({
    required this.adminsRepository,
    required this.secureStorageRepository,
  }) : super(AddNewAdminInitialState());

  final AdminsRepository adminsRepository;
  final SecureStorageRepository secureStorageRepository;

  Future<void> getUser({required String email}) async {
    emit(GetUserDataLoadingState());

    final result = await adminsRepository.getUserByEmail(email: email);

    await result.fold(
      (failure) async {
        emit(GetUserDataFailureState(errorMessage: failure.errorMessage));
      },
      (userEntity) async {
        final myUId = await secureStorageRepository.getData(key: kUserId);
        if (userEntity.uId == myUId) {
          emit(UserAlreadyAdminState());
          return;
        }

        final isAdmin = await adminsRepository.checkIfUserIsAdmin(
          uId: userEntity.uId,
        );

        isAdmin.fold(
          (failure) {
            emit(GetUserDataFailureState(errorMessage: failure.errorMessage));
          },
          (isAdmin) {
            if (isAdmin) {
              emit(UserAlreadyAdminState());
            } else {
              emit(GetUserDataSuccessState(userEntity: userEntity));
            }
          },
        );
      },
    );
  }

  Future<void> addNewAdmin({required AdminEntity adminEntity}) async {
    emit(AddNewAdminLoadingState());
    var result = await adminsRepository.promoteUserToAdmin(
      adminEntity: adminEntity,
    );
    result.fold(
      (failure) {
        emit(AddNewAdminFailureState(errorMessage: failure.errorMessage));
      },
      (success) {
        emit(AddNewAdminSuccessState());
      },
    );
  }
}
