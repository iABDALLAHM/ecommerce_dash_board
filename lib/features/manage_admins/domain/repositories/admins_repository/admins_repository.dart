import 'package:dartz/dartz.dart';
import 'package:ecommerce_dash_board/core/entities/user_entity/user_entity.dart';
import 'package:ecommerce_dash_board/core/errors/failure.dart';
import 'package:ecommerce_dash_board/features/manage_admins/domain/repositories/entities/admin_entity/admin_entity.dart';

abstract class AdminsRepository {
  Future<Either<Failure, UserEntity>> getUserByEmail({required String email});
  Future<Either<Failure, void>> promoteUserToAdmin({
    required AdminEntity adminEntity,
  });
  Future<Either<Failure, List<AdminEntity>>> getAdmins();

  Future<Either<Failure, bool>> checkIfUserIsAdmin({required String uId});
}
