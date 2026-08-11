import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import 'dashboard_menu_item.dart';

// Master menu fitur utama Finansia.
const List<DashboardMenuItem> allFinansiaActions = [
  DashboardMenuItem(
    type: QuickActionType.income,
    icon: Icons.download_rounded,
    label: 'Pemasukan',
    color: AppColors.success,
  ),
  DashboardMenuItem(
    type: QuickActionType.expense,
    icon: Icons.upload_rounded,
    label: 'Pengeluaran',
    color: AppColors.error,
  ),
  DashboardMenuItem(
    type: QuickActionType.transfer,
    icon: Icons.swap_horiz_rounded,
    label: 'Transfer',
    color: AppColors.info,
  ),
  DashboardMenuItem(
    type: QuickActionType.wallet,
    icon: Icons.account_balance_wallet_rounded,
    label: 'Dompet',
    color: AppColors.purple,
  ),
  DashboardMenuItem(
    type: QuickActionType.kpr,
    icon: Icons.calculate_rounded,
    label: 'KPR',
    color: AppColors.primary,
  ),
  DashboardMenuItem(
    type: QuickActionType.bill,
    icon: Icons.receipt_long_rounded,
    label: 'Tagihan',
    color: AppColors.warning,
  ),
  DashboardMenuItem(
    type: QuickActionType.report,
    icon: Icons.analytics_rounded,
    label: 'Laporan',
    color: AppColors.success,
  ),
  DashboardMenuItem(
    type: QuickActionType.planning,
    icon: Icons.savings_rounded,
    label: 'Target',
    color: AppColors.warning,
  ),
  DashboardMenuItem(
    type: QuickActionType.scanner,
    icon: Icons.document_scanner_rounded,
    label: 'Scan AI',
    color: AppColors.primary,
  ),
  DashboardMenuItem(
    type: QuickActionType.debt,
    icon: Icons.handshake_rounded,
    label: 'Utang',
    color: AppColors.error,
  ),
  DashboardMenuItem(
    type: QuickActionType.profile,
    icon: Icons.person_rounded,
    label: 'Profil',
    color: AppColors.info,
  ),
];
