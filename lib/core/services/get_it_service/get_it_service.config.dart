// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:cloud_firestore/cloud_firestore.dart' as _i974;
import 'package:ecommerce_dash_board/core/cubits/change_theme_cubit/change_theme_cubit.dart'
    as _i993;
import 'package:ecommerce_dash_board/core/cubits/get_user_data_cubit/get_user_data_cubit.dart'
    as _i643;
import 'package:ecommerce_dash_board/core/modules/register_module.dart'
    as _i610;
import 'package:ecommerce_dash_board/core/repositories/auth_repository/auth_repository.dart'
    as _i278;
import 'package:ecommerce_dash_board/core/repositories/auth_repository/auth_repository_implementation.dart'
    as _i561;
import 'package:ecommerce_dash_board/core/repositories/flutter_secure_storage_repository/secure_storage_repository.dart'
    as _i995;
import 'package:ecommerce_dash_board/core/repositories/flutter_secure_storage_repository/secure_storage_repository_implementation.dart'
    as _i903;
import 'package:ecommerce_dash_board/core/repositories/orders_repository/orders_repository.dart'
    as _i975;
import 'package:ecommerce_dash_board/core/repositories/orders_repository/orders_repository_implementation.dart'
    as _i8;
import 'package:ecommerce_dash_board/core/repositories/user_repository/user_repository.dart'
    as _i193;
import 'package:ecommerce_dash_board/core/repositories/user_repository/user_repository_implementation.dart'
    as _i1017;
import 'package:ecommerce_dash_board/core/services/database_service/database_service.dart'
    as _i110;
import 'package:ecommerce_dash_board/core/services/database_service/firestore_service.dart'
    as _i329;
import 'package:ecommerce_dash_board/core/services/notification_sender_service/firebase_notification_sender_service.dart'
    as _i985;
import 'package:ecommerce_dash_board/core/services/notification_sender_service/notification_sender_service.dart'
    as _i819;
import 'package:ecommerce_dash_board/core/services/secure_storage_service/flutter_secure_service.dart'
    as _i3;
import 'package:ecommerce_dash_board/core/services/secure_storage_service/flutter_secure_storage_service.dart'
    as _i380;
import 'package:ecommerce_dash_board/core/services/storage_service/storage_service.dart'
    as _i117;
import 'package:ecommerce_dash_board/core/services/storage_service/supabase_storage_service.dart'
    as _i810;
import 'package:ecommerce_dash_board/features/add_featured_product/data/repositories/featured_products_repository/featured_products_repository_implementation.dart'
    as _i243;
import 'package:ecommerce_dash_board/features/add_featured_product/domain/repositories/featured_products_repository/featured_products_repository.dart'
    as _i374;
import 'package:ecommerce_dash_board/features/add_featured_product/presentation/cubits/add_Featured_product_cubit/add_featured_product_cubit.dart'
    as _i502;
import 'package:ecommerce_dash_board/features/add_notification/data/repositories/notification_repository/notification_repository_implementation.dart'
    as _i146;
import 'package:ecommerce_dash_board/features/add_notification/domain/repositories/notification_repository/notification_repository.dart'
    as _i976;
import 'package:ecommerce_dash_board/features/add_notification/presentation/cubits/add_notification_cubit/add_notification_cubit.dart'
    as _i775;
import 'package:ecommerce_dash_board/features/add_product/data/repositories/images_repository/images_repository_implementation.dart'
    as _i999;
import 'package:ecommerce_dash_board/features/add_product/data/repositories/products_repository/products_repository_implementation.dart'
    as _i116;
import 'package:ecommerce_dash_board/features/add_product/domain/repositories/images_repository/images_repository.dart'
    as _i297;
import 'package:ecommerce_dash_board/features/add_product/domain/repositories/products_repository/products_repostory.dart'
    as _i205;
import 'package:ecommerce_dash_board/features/add_product/presentation/manager/add_product_cubit/add_product_cubit.dart'
    as _i378;
import 'package:ecommerce_dash_board/features/auth/data/services/auth_service/auth_service.dart'
    as _i85;
import 'package:ecommerce_dash_board/features/auth/data/services/auth_service/firebase_auth_service.dart'
    as _i48;
import 'package:ecommerce_dash_board/features/auth/presentation/cubits/login_cubit/login_cubit.dart'
    as _i1043;
import 'package:ecommerce_dash_board/features/dashboard/presentation/cubits/get_orders_cubit/get_orders_cubit.dart'
    as _i401;
import 'package:ecommerce_dash_board/features/dashboard/presentation/cubits/sign_out_cubit/sign_out_cubit.dart'
    as _i798;
import 'package:ecommerce_dash_board/features/manage_admins/data/repositories/admins_repository/admins_repository_implementation.dart'
    as _i563;
import 'package:ecommerce_dash_board/features/manage_admins/domain/repositories/admins_repository/admins_repository.dart'
    as _i148;
import 'package:ecommerce_dash_board/features/manage_admins/presentation/cubits/admin_cubit/admin_cubit.dart'
    as _i277;
import 'package:ecommerce_dash_board/features/manage_admins/presentation/cubits/get_admins_cubit/get_admins_cubit.dart'
    as _i869;
import 'package:ecommerce_dash_board/features/orders/orders.dart' as _i236;
import 'package:ecommerce_dash_board/features/orders/presentation/cubits/change_order_status_cubit/change_order_status_cubit.dart'
    as _i551;
import 'package:ecommerce_dash_board/features/orders/presentation/cubits/get_stream_orders_cubit/get_orders_and_user_data_cubit.dart'
    as _i321;
import 'package:ecommerce_dash_board/features/splash/presentation/cubits/splash_cubit/splash_cubit.dart'
    as _i115;
import 'package:firebase_auth/firebase_auth.dart' as _i59;
import 'package:flutter_secure_storage/flutter_secure_storage.dart' as _i558;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:supabase_flutter/supabase_flutter.dart' as _i454;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final registerModule = _$RegisterModule();
    gh.factory<_i993.ChangeThemeCubit>(() => _i993.ChangeThemeCubit());
    gh.singleton<_i974.FirebaseFirestore>(
      () => registerModule.firebaseFirestore,
    );
    gh.singleton<_i59.FirebaseAuth>(() => registerModule.firebaseAuth);
    gh.singleton<_i454.Supabase>(() => registerModule.supabase);
    gh.singleton<_i558.FlutterSecureStorage>(
      () => registerModule.secureStorage,
    );
    gh.lazySingleton<_i3.FlutterSecureService>(
      () => _i380.FlutterSecureStorageService(
        storage: gh<_i558.FlutterSecureStorage>(),
      ),
    );
    gh.lazySingleton<_i995.SecureStorageRepository>(
      () => _i903.SecureStorageRepositoryImplementation(
        flutterSecureService: gh<_i3.FlutterSecureService>(),
      ),
    );
    gh.lazySingleton<_i819.NotificationSenderService>(
      () => _i985.FirebaseNotificationSenderService(),
    );
    gh.lazySingleton<_i85.AuthService>(
      () => _i48.FirebaseAuthService(firebaseAuth: gh<_i59.FirebaseAuth>()),
    );
    gh.lazySingleton<_i110.DatabaseService>(
      () => _i329.FirestoreService(firestore: gh<_i974.FirebaseFirestore>()),
    );
    gh.lazySingleton<_i278.AuthRepository>(
      () => _i561.AuthRepositoryImplementation(
        authService: gh<_i85.AuthService>(),
        databaseService: gh<_i110.DatabaseService>(),
      ),
    );
    gh.lazySingleton<_i117.StorageService>(
      () => _i810.SupabaseStorageService(supabase: gh<_i454.Supabase>()),
    );
    gh.lazySingleton<_i297.ImagesRepository>(
      () => _i999.ImagesRepositoryImplementation(
        storageService: gh<_i117.StorageService>(),
      ),
    );
    gh.factory<_i1043.LoginCubit>(
      () => _i1043.LoginCubit(
        authRepository: gh<_i278.AuthRepository>(),
        secureStorageRepository: gh<_i995.SecureStorageRepository>(),
      ),
    );
    gh.factory<_i798.SignOutCubit>(
      () => _i798.SignOutCubit(
        authRepository: gh<_i278.AuthRepository>(),
        secureStorageRepository: gh<_i995.SecureStorageRepository>(),
      ),
    );
    gh.factory<_i115.SplashCubit>(
      () => _i115.SplashCubit(
        authRepository: gh<_i278.AuthRepository>(),
        secureStorageRepository: gh<_i995.SecureStorageRepository>(),
      ),
    );
    gh.lazySingleton<_i193.UserRepository>(
      () => _i1017.UserRepositoryImplementation(
        databaseService: gh<_i110.DatabaseService>(),
      ),
    );
    gh.lazySingleton<_i975.OrderRepository>(
      () => _i8.OrdersRepositoryImplementation(
        databaseService: gh<_i110.DatabaseService>(),
      ),
    );
    gh.lazySingleton<_i148.AdminsRepository>(
      () => _i563.AdminsRepositoryImplementation(
        databaseService: gh<_i110.DatabaseService>(),
      ),
    );
    gh.factory<_i643.GetUserDataCubit>(
      () => _i643.GetUserDataCubit(
        userRepository: gh<_i193.UserRepository>(),
        secureStorageRepository: gh<_i995.SecureStorageRepository>(),
      ),
    );
    gh.factory<_i401.GetOrdersCubit>(
      () => _i401.GetOrdersCubit(orderRepository: gh<_i236.OrderRepository>()),
    );
    gh.factory<_i321.GetOrdersAndUserDataCubit>(
      () => _i321.GetOrdersAndUserDataCubit(
        orderRepository: gh<_i236.OrderRepository>(),
      ),
    );
    gh.lazySingleton<_i976.NotificationRepository>(
      () => _i146.NotificationRepositoryImplementation(
        databaseService: gh<_i110.DatabaseService>(),
      ),
    );
    gh.lazySingleton<_i205.ProductsRepostory>(
      () => _i116.ProductsRepositoryImplementation(
        databaseService: gh<_i110.DatabaseService>(),
      ),
    );
    gh.lazySingleton<_i374.FeaturedProductsRepository>(
      () => _i243.FeaturedProductsRepositoryImplementation(
        databaseService: gh<_i110.DatabaseService>(),
      ),
    );
    gh.factory<_i277.AdminCubit>(
      () => _i277.AdminCubit(
        adminsRepository: gh<_i148.AdminsRepository>(),
        secureStorageRepository: gh<_i995.SecureStorageRepository>(),
      ),
    );
    gh.factory<_i869.GetAdminsCubit>(
      () => _i869.GetAdminsCubit(
        adminsRepository: gh<_i148.AdminsRepository>(),
        secureStorageRepository: gh<_i995.SecureStorageRepository>(),
      ),
    );
    gh.factory<_i378.AddProductCubit>(
      () => _i378.AddProductCubit(
        imagesRepo: gh<_i297.ImagesRepository>(),
        productsRepo: gh<_i205.ProductsRepostory>(),
      ),
    );
    gh.factory<_i502.AddFeaturedProductCubit>(
      () => _i502.AddFeaturedProductCubit(
        featuredProductRepository: gh<_i374.FeaturedProductsRepository>(),
        imageRepo: gh<_i297.ImagesRepository>(),
      ),
    );
    gh.factory<_i551.ChangeOrderStatusCubit>(
      () => _i551.ChangeOrderStatusCubit(
        orderRepository: gh<_i975.OrderRepository>(),
      ),
    );
    gh.factory<_i775.AddNotificationCubit>(
      () => _i775.AddNotificationCubit(
        notificationRepo: gh<_i976.NotificationRepository>(),
        imagesRepo: gh<_i297.ImagesRepository>(),
      ),
    );
    return this;
  }
}

class _$RegisterModule extends _i610.RegisterModule {}
