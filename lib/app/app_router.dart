import 'package:go_router/go_router.dart';

// --- IMPORT MODULE ANALYTICS ---
import '../features/analytics/presentation/pages/analytics_page.dart';
import '../features/analytics/domain/entities/analytics_export_request.dart';
import '../features/analytics/presentation/pages/analytics_export_page.dart';

// --- IMPORT MODULE BILLS ---
import '../features/bills/presentation/pages/add_bill_page.dart';
import '../features/bills/presentation/pages/bill_calendar_page.dart';
import '../features/bills/presentation/pages/bill_detail_page.dart';
import '../features/bills/presentation/pages/bills_list_page.dart';

// --- IMPORT MODULE AUTH ---
import '../features/onboarding/presentation/pages/splash_page.dart';
import '../features/onboarding/presentation/pages/onboarding_page.dart';
import '../features/auth/presentation/pages/login_page.dart';
import '../features/auth/presentation/pages/register_page.dart';
import '../features/auth/presentation/pages/pin_lock_screen_page.dart';
import '../features/auth/presentation/pages/biometric_screen_page.dart';
import '../features/auth/presentation/pages/lock_screen_page.dart';
import '../features/auth/presentation/pages/forgot_password_page.dart';

// --- IMPORT MODULE DASHBOARD ---
import '../features/dashboard/presentation/pages/main_page.dart';
import '../features/dashboard/presentation/pages/dashboard_page.dart';

// --- IMPORT MODULE WALLET ---
import '../features/wallet/data/models/wallet_data.dart';
import '../features/wallet/presentation/mock/mock_wallet_data.dart';
import '../features/wallet/presentation/pages/add_wallet_page.dart';
import '../features/wallet/presentation/pages/edit_wallet_page.dart';
import '../features/wallet/presentation/pages/wallet_detail_page.dart';
import '../features/wallet/presentation/pages/wallet_page.dart';

// --- IMPORT MODULE TRANSACTION ---
import '../features/transaction/presentation/pages/transaction_page.dart';
import '../features/transaction/presentation/pages/transaction_detail_page.dart';
import '../features/transaction/presentation/pages/transaction_history_page.dart';
import '../features/transaction/domain/entities/transaction_entity.dart';

// --- IMPORT MODULE KPR ---
import '../features/kpr/presentation/pages/kpr_calculator_page.dart';

// --- IMPORT MODULE PLANNING ---
import '../features/planning/presentation/pages/planning_page.dart';

// --- IMPORT MODULE SCANNER ---
import '../features/scanner/presentation/pages/scanner_camera_page.dart';

// --- IMPORT MODULE PROFILE ---
import '../features/profile/presentation/pages/profile_page.dart';

// --- IMPORT MODULE DEBT ---
import '../features/debt/presentation/pages/debt_list_page.dart';
import '../features/debt/presentation/pages/debt_detail_page.dart';
import '../features/debt/presentation/pages/add_debt_page.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
          path: '/',
          name: 'splash',
          builder: (context, state) => const SplashPage()),
      GoRoute(
          path: '/onboarding',
          name: 'onboarding',
          builder: (context, state) => const OnboardingPage()),
      GoRoute(
          path: '/login',
          name: 'login',
          builder: (context, state) => const LoginPage()),
      GoRoute(
          path: '/register',
          name: 'register',
          builder: (context, state) => const RegisterPage()),
      GoRoute(
          path: '/pin',
          name: 'pin',
          builder: (context, state) => const PinLockScreenPage()),
      GoRoute(
          path: '/lockscreen',
          name: 'lockscreen',
          builder: (context, state) => const LockScreenPage()),
      GoRoute(
          path: '/biometric',
          name: 'biometric',
          builder: (context, state) => const BiometricScreenPage()),
      GoRoute(
          path: '/forgot-password',
          name: 'forgot-password',
          builder: (context, state) => const ForgotPasswordPage()),
      GoRoute(
          path: '/main',
          name: 'main',
          builder: (context, state) => const MainPage()),
      GoRoute(
          path: '/dashboard',
          name: 'dashboard',
          builder: (context, state) => const DashboardPage()),

      // --- WALLET ROUTES ---
      GoRoute(
          path: '/wallet',
          name: 'wallet',
          builder: (context, state) => const WalletPage()),
      GoRoute(
        path: '/wallet/detail',
        name: 'wallet-detail',
        builder: (context, state) => WalletDetailPage(
          wallet: state.extra is WalletData
              ? state.extra! as WalletData
              : mockWallets.first,
          initialSensitiveDataVisible:
              state.uri.queryParameters['hideSensitive'] != 'true',
        ),
      ),
      GoRoute(
        path: '/wallet/add',
        name: 'wallet-add',
        builder: (context, state) => const AddWalletPage(),
      ),
      GoRoute(
        path: '/wallet/edit',
        name: 'wallet-edit',
        builder: (context, state) => EditWalletPage(
          wallet: state.extra is WalletData
              ? state.extra! as WalletData
              : mockWallets.first,
        ),
      ),

      // --- TRANSACTION ROUTES ---
      GoRoute(
          path: '/transaction',
          name: 'transaction',
          builder: (context, state) => const TransactionPage()),
      GoRoute(
        path: '/transactions/history',
        name: 'transaction-history',
        builder: (context, state) {
          final type = switch (state.uri.queryParameters['type']) {
            'expense' => TransactionType.expense,
            'income' => TransactionType.income,
            'transfer' => TransactionType.transfer,
            _ => null,
          };
          return TransactionHistoryPage(
            initialType: type,
            initialQuery: state.uri.queryParameters['query'] ?? '',
          );
        },
      ),
      GoRoute(
        path: '/transactions/detail',
        name: 'transaction-detail',
        builder: (context, state) => TransactionDetailPage(
          transactionId: state.extra is String ? state.extra! as String : null,
        ),
      ),

      // --- ANALYTICS ROUTES ---
      GoRoute(
          path: '/analytics',
          name: 'analytics',
          builder: (context, state) => const AnalyticsPage()),
      GoRoute(
        path: '/analytics/export',
        name: 'analytics-export',
        builder: (context, state) => AnalyticsExportPage(
          request: state.extra is AnalyticsExportRequest
              ? state.extra! as AnalyticsExportRequest
              : null,
        ),
      ),

      // --- BILLS ROUTES ---
      GoRoute(
        path: '/bills',
        name: 'bills',
        builder: (context, state) => const BillsListPage(),
      ),
      GoRoute(
        path: '/bills/calendar',
        name: 'bills-calendar',
        builder: (context, state) => const BillCalendarPage(),
      ),
      GoRoute(
        path: '/bills/add',
        name: 'bills-add',
        builder: (context, state) => const AddBillPage(),
      ),
      GoRoute(
        path: '/bills/detail',
        name: 'bills-detail',
        builder: (context, state) => BillDetailPage(
          billId: state.extra is String
              ? state.extra! as String
              : 'bill-electricity',
        ),
      ),

      // --- KPR ROUTES ---
      GoRoute(
          path: '/kpr',
          name: 'kpr',
          builder: (context, state) => const KprCalculatorPage()),

      // --- PLANNING ROUTES ---
      GoRoute(
          path: '/planning',
          name: 'planning',
          builder: (context, state) => const PlanningPage()),

      // --- SCANNER ROUTES ---
      GoRoute(
          path: '/scanner',
          name: 'scanner',
          builder: (context, state) => const ScannerCameraPage()),

      // --- DEBT ROUTES ---
      GoRoute(
          path: '/debt',
          name: 'debt',
          builder: (context, state) => const DebtListPage()),
      GoRoute(
        path: '/debt/detail',
        name: 'debt-detail',
        builder: (context, state) => DebtDetailPage(
          debtId: state.extra is String ? state.extra! as String : null,
        ),
      ),
      GoRoute(
        path: '/debt/add',
        name: 'debt-add',
        builder: (context, state) => const AddDebtPage(),
      ),

      // --- PROFILE ROUTES ---
      GoRoute(
          path: '/profile',
          name: 'profile',
          builder: (context, state) => const ProfilePage()),
    ],
  );
}
