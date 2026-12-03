import 'package:ecommerce_dash_board/core/repositories/flutter_secure_storage_repository/secure_storage_repository.dart';
import 'package:ecommerce_dash_board/core/services/get_it_service/get_it_service.dart';
import 'package:ecommerce_dash_board/features/manage_admins/domain/repositories/admins_repository/admins_repository.dart';
import 'package:ecommerce_dash_board/features/manage_admins/presentation/cubits/admin_cubit/admin_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ManageAdminsViewBlocProvider extends StatelessWidget {
  const ManageAdminsViewBlocProvider({super.key, required this.child});
  final Widget child;
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AdminCubit(
        adminsRepository: getIt<AdminsRepository>(),
        secureStorageRepository: getIt<SecureStorageRepository>(),
      ),
      child: child,
    );
  }
}
