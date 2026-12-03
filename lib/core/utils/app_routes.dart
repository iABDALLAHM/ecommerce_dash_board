import 'package:ecommerce_dash_board/features/add_featured_product/presentation/views/add_featured_product_view.dart';
import 'package:ecommerce_dash_board/features/add_notification/add_notification.dart';
import 'package:ecommerce_dash_board/features/add_product/add_product.dart';
import 'package:ecommerce_dash_board/features/auth/presentation/views/login_view.dart';
import 'package:ecommerce_dash_board/features/dashboard/presentation/views/dashboard_view.dart';
import 'package:ecommerce_dash_board/features/manage_admins/presentation/views/admins_view.dart';
import 'package:ecommerce_dash_board/features/manage_admins/presentation/views/manage_admins_view.dart';
import 'package:ecommerce_dash_board/features/orders/presentation/views/orders_view.dart';
import 'package:ecommerce_dash_board/features/splash/presentation/views/splash_view.dart';
import 'package:go_router/go_router.dart';

class AppRoutes {
  static String splash = "/";
  static String login = "/login";
  static String addProduct = "/addProduct";
  static String dashboard = "/dashboard";
  static String orders = "/orders";
  static String addNotification = "/addNotification";
  static String addFeaturedProduct = "/addFeatured";
  static String manageAdmins = "/manageAdmins";
  static String adminsPage = "/adminsPage";
  static final GoRouter router = GoRouter(
    initialLocation: splash,
    routes: [
      GoRoute(path: login, builder: (context, state) => LoginView()),
      GoRoute(path: adminsPage, builder: (context, state) => AdminsView()),
      GoRoute(path: splash, builder: (context, state) => SplashView()),
      GoRoute(path: manageAdmins, builder: (context, state) => ManageAdminsView()),
      GoRoute(path: addProduct, builder: (context, state) => AddProductView()),
      GoRoute(path: dashboard, builder: (context, state) => DashboardView()),
      GoRoute(
        path: addNotification,
        builder: (context, state) => AddNotificationView(),
      ),
      GoRoute(path: orders, builder: (context, state) => OrdersView()),
      GoRoute(
        path: addFeaturedProduct,
        builder: (context, state) => AddFeaturedProductView(),
      ),
    ],
  );
}
