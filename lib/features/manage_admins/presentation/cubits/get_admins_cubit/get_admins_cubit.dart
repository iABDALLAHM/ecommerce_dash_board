import 'package:ecommerce_dash_board/constants.dart';
import 'package:ecommerce_dash_board/core/repositories/flutter_secure_storage_repository/secure_storage_repository.dart';
import 'package:ecommerce_dash_board/features/manage_admins/domain/repositories/admins_repository/admins_repository.dart';
import 'package:ecommerce_dash_board/features/manage_admins/domain/repositories/entities/admin_entity/admin_entity.dart';
import 'package:ecommerce_dash_board/features/manage_admins/presentation/cubits/get_admins_cubit/get_admins_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetAdminsCubit extends Cubit<GetAdminsState> {
  GetAdminsCubit({
    required this.adminsRepository,
    required this.secureStorageRepository,
  }) : super(GetAdminsInitialState());

  final AdminsRepository adminsRepository;
  final SecureStorageRepository secureStorageRepository;

  final List<AdminEntity> listOfAdmins = [];

  Future<void> getAdmins() async {
    emit(GetAdminsLoadingState());
    var userId = await secureStorageRepository.getData(key: kUserId);
    var result = await adminsRepository.getAdmins();
    result.fold(
      (failure) {
        emit(GetAdminsFailureState(errorMessage: failure.errorMessage));
      },
      (adminsList) {
        if (adminsList.isEmpty) {
          emit(GetAdminsEmptyState());
        } else {
          for (var item in adminsList) {
            if (item.uId != userId) {
              listOfAdmins.add(item);
            }
          }
          if (listOfAdmins.isEmpty) {
            emit(GetAdminsEmptyState());
          } else {
            emit(GetAdminsSuccessState(adminsList: listOfAdmins));
          }
        }
      },
    );
  }
}
