import 'dart:developer';
import 'package:dartz/dartz.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:ecommerce_dash_board/core/entities/user_entity/user_entity.dart';
import 'package:ecommerce_dash_board/core/errors/custom_exception.dart';
import 'package:ecommerce_dash_board/core/errors/failure.dart';
import 'package:ecommerce_dash_board/core/errors/server_failure.dart';
import 'package:ecommerce_dash_board/core/models/query_prams.dart';
import 'package:ecommerce_dash_board/core/models/user_model/user_model.dart';
import 'package:ecommerce_dash_board/core/services/database_service/database_service.dart';
import 'package:ecommerce_dash_board/core/utils/backend_end_points.dart';
import 'package:ecommerce_dash_board/features/manage_admins/data/models/admin_model/admin_model.dart';
import 'package:ecommerce_dash_board/features/manage_admins/domain/repositories/admins_repository/admins_repository.dart';
import 'package:ecommerce_dash_board/features/manage_admins/domain/repositories/entities/admin_entity/admin_entity.dart';
import 'package:ecommerce_dash_board/generated/locale_keys.g.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: AdminsRepository)
class AdminsRepositoryImplementation implements AdminsRepository {
  final DatabaseService databaseService;

  AdminsRepositoryImplementation({required this.databaseService});

  @override
  Future<Either<Failure, UserEntity>> getUserByEmail({
    required String email,
  }) async {
    try {
      var data = await databaseService.getQueryData(
        path: BackendEndPoints.usersCollection,
        query: QueryParams(
          conditions: [QueryCondition(field: "email", isEqualTo: email)],
        ),
      );
      UserEntity userEntity = UserModel.fromJson(data).toEntity();
      return Right(userEntity);
    } on CustomException catch (e) {
      log(
        "error happend in AdminsRepositoryImplementation in getUserByEmail the error : $e",
      );
      return Left(ServerFailure(errorMessage: e.exceptionMeassge));
    }
  }

  @override
  Future<Either<Failure, List<AdminEntity>>> getAdmins() async {
    try {
      var data = await databaseService.getData(
        path: BackendEndPoints.adminsCollection,
      );
      List<AdminEntity> adminsList = [];
      for (var admin in data) {
        adminsList.add(AdminModel.fromJson(admin).toEntity());
      }
      return Right(adminsList);
    } on CustomException catch (e) {
      log(
        "error happend in AdminsRepositoryImplementation in getAdmins the error : $e",
      );
      return Left(ServerFailure(errorMessage: e.exceptionMeassge));
    }
  }

  @override
  Future<Either<Failure, void>> promoteUserToAdmin({
    required AdminEntity adminEntity,
  }) async {
    try {
      var data = AdminModel.fromEntity(adminEntity: adminEntity).toMap();
      await databaseService.addSingleData(
        documentId: adminEntity.uId,
        path: BackendEndPoints.adminsCollection,
        data: data,
      );
      return Right(null);
    } on CustomException catch (e) {
      log(
        "error happend in AdminsRepositoryImplementation in getAdmins the error : $e",
      );
      return Left(ServerFailure(errorMessage: e.exceptionMeassge));
    }
  }

  @override
  Future<Either<Failure, bool>> checkIfUserIsAdmin({
    required String uId,
  }) async {
    try {
      final isAdmin = await databaseService.checkIfDataExists(
        path: BackendEndPoints.adminsCollection,
        documentId: uId,
      );
      return Right(isAdmin);
    } catch (e) {
      log(
        "error happend in AdminsRepositoryImplementation in checkIfUserIsAdmin the error : $e",
      );
      return Left(
        ServerFailure(
          errorMessage: LocaleKeys.manageAdmins_messages_checkAdminPermissions
              .tr(),
        ),
      );
    }
  }
}
