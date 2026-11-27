import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/presentation/screens/auth_gate.dart';
import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/dashboard/presentation/screens/dashboard_screen.dart';
import '../../features/stock/domain/entities/stock_entry_entity.dart';
import '../../features/stock/presentation/screens/add_stock_entry_screen.dart';
import '../../features/stock/presentation/screens/stock_detail_screen.dart';
import '../../features/stock/presentation/screens/stock_entries_screen.dart';
import '../../features/stock/presentation/screens/stock_success_screen.dart';
import '../../features/sync/presentation/screens/sync_status_screen.dart';

class AppRoutes {
  AppRoutes._();

  static const String splash = '/';
  static const String login = '/login';
  static const String dashboard = '/dashboard';
  static const String stockEntries = '/stock-entries';
  static const String addStock = '/add-stock';
  static const String stockDetail = '/stock-detail';
  static const String stockSuccess = '/stock-success';
  static const String syncStatus = '/sync-status';
}

final goRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: AppRoutes.splash,
    routes: [
      GoRoute(
        path: AppRoutes.splash,
        builder: (context, state) => const AuthGate(),
      ),
      GoRoute(
        path: AppRoutes.login,
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: AppRoutes.dashboard,
        builder: (context, state) => const DashboardScreen(),
      ),
      GoRoute(
        path: AppRoutes.stockEntries,
        builder: (context, state) => const StockEntriesScreen(),
      ),
      GoRoute(
        path: AppRoutes.addStock,
        builder: (context, state) => const AddStockEntryScreen(),
      ),
      GoRoute(
        path: AppRoutes.stockDetail,
        builder: (context, state) {
          final entry = state.extra as StockEntryEntity;
          return StockDetailScreen(entry: entry);
        },
      ),
      GoRoute(
        path: AppRoutes.stockSuccess,
        builder: (context, state) => const StockSuccessScreen(),
      ),
      GoRoute(
        path: AppRoutes.syncStatus,
        builder: (context, state) => const SyncStatusScreen(),
      ),
    ],
  );
});
