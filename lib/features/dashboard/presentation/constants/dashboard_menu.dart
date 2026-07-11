import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../data/models/quick_action_model.dart';

// ✅ ALL ACTIONS: Master Menu Fitur Utama Finansia (Statis)
const List<QuickActionModel> allFinansiaActions = [
  QuickActionModel(
      type: QuickActionType.income,
      icon: Icons.download_rounded,
      label: "Pemasukan",
      color: AppColors.success),
  QuickActionModel(
      type: QuickActionType.expense,
      icon: Icons.upload_rounded,
      label: "Pengeluaran",
      color: AppColors.error),
  QuickActionModel(
      type: QuickActionType.transfer,
      icon: Icons.swap_horiz_rounded,
      label: "Transfer",
      color: AppColors.primary),
  QuickActionModel(
      type: QuickActionType.wallet,
      icon: Icons.account_balance_wallet_rounded,
      label: "Dompet",
      color: AppColors.purple),
  QuickActionModel(
      type: QuickActionType.kpr,
      icon: Icons.calculate_rounded,
      label: "KPR",
      color: AppColors.primary),
  QuickActionModel(
      type: QuickActionType.bill,
      icon: Icons.receipt_long_rounded,
      label: "Tagihan",
      color: AppColors.warning),
  QuickActionModel(
      type: QuickActionType.report,
      icon: Icons.analytics_rounded,
      label: "Laporan",
      color: AppColors.success),
  QuickActionModel(
      type: QuickActionType.planning,
      icon: Icons.savings_rounded,
      label: "Target",
      color: AppColors.primary),
  QuickActionModel(
      type: QuickActionType.scanner,
      icon: Icons.document_scanner_rounded,
      label: "Scan AI",
      color: AppColors.purple),
  QuickActionModel(
      type: QuickActionType.debt,
      icon: Icons.handshake_rounded,
      label: "Utang",
      color: AppColors.error),
];

// ✅ USER FAVORITES: Urutan Menu Utama di Dashboard Pengguna (Dinamis)
const List<QuickActionType> mockFavoriteActionTypes = [
  QuickActionType.scanner,
  QuickActionType.planning,
  QuickActionType.transfer,
  QuickActionType.wallet,
  QuickActionType.kpr,
  QuickActionType.report,
  QuickActionType.income,
];
