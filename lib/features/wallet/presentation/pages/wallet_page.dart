import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../shared/design_system/app_navigation_metrics.dart';
import '../../../../shared/presentation/widgets/app_balance_hero_card.dart';
import '../../../../shared/presentation/widgets/app_glass_icon_button.dart';
import '../../../../shared/presentation/widgets/app_glass_surface.dart';
import '../../../../shared/presentation/widgets/app_main_page_header.dart';
import '../../../../shared/utils/currency_formatter.dart';
import '../../data/models/wallet_data.dart';
import '../mock/mock_wallet_data.dart';
import '../models/wallet_edit_result.dart';
import '../widgets/wallet_card.dart';

enum _WalletFilter { all, cash, bank, eWallet, creditCard }

extension on _WalletFilter {
  String get label {
    switch (this) {
      case _WalletFilter.all:
        return 'Semua';
      case _WalletFilter.cash:
        return 'Cash';
      case _WalletFilter.bank:
        return 'Bank';
      case _WalletFilter.eWallet:
        return 'E-Wallet';
      case _WalletFilter.creditCard:
        return 'Kartu Kredit';
    }
  }

  WalletType? get walletType {
    switch (this) {
      case _WalletFilter.all:
        return null;
      case _WalletFilter.cash:
        return WalletType.cash;
      case _WalletFilter.bank:
        return WalletType.bank;
      case _WalletFilter.eWallet:
        return WalletType.eWallet;
      case _WalletFilter.creditCard:
        return WalletType.creditCard;
    }
  }
}

class WalletPage extends StatefulWidget {
  const WalletPage({
    this.isBottomNavigationActive = false,
    super.key,
  });

  final bool isBottomNavigationActive;

  @override
  State<WalletPage> createState() => _WalletPageState();
}

class _WalletPageState extends State<WalletPage> {
  final TextEditingController _searchController = TextEditingController();
  final List<WalletData> _wallets = List<WalletData>.of(mockWallets);

  _WalletFilter _selectedFilter = _WalletFilter.all;
  bool _isPrivacyEnabled = false;

  List<WalletData> get _filteredWallets {
    final query = _searchController.text.trim().toLowerCase();
    final selectedType = _selectedFilter.walletType;

    return _wallets.where((wallet) {
      final matchesType = selectedType == null || wallet.type == selectedType;
      final matchesQuery = query.isEmpty ||
          wallet.name.toLowerCase().contains(query) ||
          wallet.institution.toLowerCase().contains(query);
      return matchesType && matchesQuery;
    }).toList();
  }

  double get _combinedBalance {
    return _wallets.fold<double>(0, (total, wallet) => total + wallet.balance);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _addWallet() async {
    final wallet = await context.push<WalletData>('/wallet/add');
    if (!mounted || wallet == null) return;

    setState(() => _wallets.add(wallet));
    _showMessage('${wallet.name} berhasil ditambahkan');
  }

  Future<void> _openDetail(WalletData wallet) async {
    final result = await context.push<Object?>(
      '/wallet/detail?hideSensitive=$_isPrivacyEnabled',
      extra: wallet,
    );
    if (!mounted || result == null) return;

    if (result is WalletDeletedResult) {
      setState(() {
        _wallets.removeWhere((item) => item.id == result.walletId);
      });
      _showMessage('${result.walletName} berhasil dihapus');
      return;
    }

    if (result is! WalletData) return;

    final index = _wallets.indexWhere((item) => item.id == result.id);
    if (index < 0) return;
    setState(() => _wallets[index] = result);
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final wallets = _filteredWallets;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: AppColors.transparent,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
      ),
      child: Scaffold(
        backgroundColor: AppColors.transparent,
        body: SafeArea(
          bottom: false,
          child: Column(
            children: [
              _WalletHeader(
                isBottomNavigationActive: widget.isBottomNavigationActive,
                combinedBalance: _combinedBalance,
                isPrivacyEnabled: _isPrivacyEnabled,
                onPrivacyToggle: () {
                  setState(() => _isPrivacyEnabled = !_isPrivacyEnabled);
                },
                onAddTap: _addWallet,
              ),
              const SizedBox(height: 18),
              Expanded(
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: AppColors.background.withValues(alpha: 0.97),
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(40),
                    ),
                  ),
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.fromLTRB(24, 26, 24, 14),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: TextField(
                                controller: _searchController,
                                onChanged: (_) => setState(() {}),
                                textInputAction: TextInputAction.search,
                                decoration: InputDecoration(
                                  hintText: 'Cari dompet',
                                  prefixIcon: const Icon(
                                    Icons.search_rounded,
                                    color: AppColors.neutral500,
                                  ),
                                  suffixIcon: _searchController.text.isEmpty
                                      ? null
                                      : IconButton(
                                          tooltip: 'Hapus pencarian',
                                          onPressed: () {
                                            _searchController.clear();
                                            setState(() {});
                                          },
                                          icon: const Icon(Icons.close_rounded),
                                        ),
                                  filled: true,
                                  fillColor: AppColors.neutral50,
                                  contentPadding: const EdgeInsets.symmetric(
                                    horizontal: 16,
                                    vertical: 14,
                                  ),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(16),
                                    borderSide: const BorderSide(
                                      color: AppColors.neutral200,
                                    ),
                                  ),
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(16),
                                    borderSide: const BorderSide(
                                      color: AppColors.neutral200,
                                    ),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(16),
                                    borderSide: const BorderSide(
                                      color: AppColors.primary,
                                      width: 2,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),
                            _WalletFilterButton(
                              selectedFilter: _selectedFilter,
                              onFilterChanged: (filter) {
                                setState(() => _selectedFilter = filter);
                              },
                            ),
                          ],
                        ),
                      ),
                      Expanded(
                        child: Padding(
                          key: const ValueKey(
                            'wallet-bottom-navigation-clearance',
                          ),
                          padding: EdgeInsets.only(
                            bottom: widget.isBottomNavigationActive
                                ? AppNavigationMetrics.bottomViewportInset
                                : 0,
                          ),
                          child: ClipRect(
                            key: const ValueKey('wallet-content-clip'),
                            child: wallets.isEmpty
                                ? const _EmptyWalletResult()
                                : ListView.builder(
                                    padding: EdgeInsets.fromLTRB(
                                      24,
                                      4,
                                      24,
                                      widget.isBottomNavigationActive
                                          ? AppNavigationMetrics
                                              .contentEndPadding
                                          : 32,
                                    ),
                                    itemCount: wallets.length,
                                    itemBuilder: (context, index) {
                                      final wallet = wallets[index];
                                      return WalletCard(
                                        wallet: wallet,
                                        isSensitiveDataVisible:
                                            !_isPrivacyEnabled,
                                        onTap: () => _openDetail(wallet),
                                      );
                                    },
                                  ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _WalletHeader extends StatelessWidget {
  const _WalletHeader({
    required this.isBottomNavigationActive,
    required this.combinedBalance,
    required this.isPrivacyEnabled,
    required this.onPrivacyToggle,
    required this.onAddTap,
  });

  final bool isBottomNavigationActive;
  final double combinedBalance;
  final bool isPrivacyEnabled;
  final VoidCallback onPrivacyToggle;
  final VoidCallback onAddTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        if (isBottomNavigationActive)
          AppMainPageHeader(
            title: 'Dompet',
            action: AppGlassIconButton(
              tooltip: 'Tambah dompet',
              onPressed: onAddTap,
              icon: Icons.add_rounded,
            ),
          )
        else
          AppMainPageHeader.detail(
            title: 'Dompet',
            action: AppGlassIconButton(
              tooltip: 'Tambah dompet',
              onPressed: onAddTap,
              icon: Icons.add_rounded,
            ),
          ),
        const SizedBox(height: 10),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: AppBalanceHeroCard(
            label: 'Total Saldo Bersih',
            amount: CurrencyFormatter.rupiah(combinedBalance),
            isAmountVisible: !isPrivacyEnabled,
            onVisibilityToggle: onPrivacyToggle,
          ),
        ),
      ],
    );
  }
}

class _WalletFilterButton extends StatelessWidget {
  const _WalletFilterButton({
    required this.selectedFilter,
    required this.onFilterChanged,
  });

  final _WalletFilter selectedFilter;
  final ValueChanged<_WalletFilter> onFilterChanged;

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<_WalletFilter>(
      tooltip: 'Filter jenis dompet: ${selectedFilter.label}',
      onSelected: onFilterChanged,
      position: PopupMenuPosition.under,
      itemBuilder: (context) {
        return _WalletFilter.values.map((filter) {
          return PopupMenuItem<_WalletFilter>(
            value: filter,
            child: Row(
              children: [
                Icon(
                  filter == selectedFilter
                      ? Icons.check_rounded
                      : Icons.wallet_outlined,
                  color: filter == selectedFilter
                      ? AppColors.primary
                      : AppColors.neutral500,
                  size: 20,
                ),
                const SizedBox(width: 10),
                Text(filter.label),
              ],
            ),
          );
        }).toList();
      },
      child: AppGlassSurface(
        level: AppGlassLevel.subtle,
        width: 54,
        height: 54,
        radius: 16,
        padding: EdgeInsets.zero,
        color: AppColors.background.withValues(alpha: 0.72),
        borderColor: selectedFilter == _WalletFilter.all
            ? AppColors.neutral200
            : AppColors.primary,
        child: Stack(
          alignment: Alignment.center,
          children: [
            const Icon(
              Icons.tune_rounded,
              color: AppColors.neutral700,
              size: 22,
            ),
            if (selectedFilter != _WalletFilter.all)
              const Positioned(
                top: 10,
                right: 10,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    shape: BoxShape.circle,
                  ),
                  child: SizedBox(width: 7, height: 7),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _EmptyWalletResult extends StatelessWidget {
  const _EmptyWalletResult();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 64,
              height: 64,
              decoration: const BoxDecoration(
                color: AppColors.primaryBackground,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.account_balance_wallet_outlined,
                color: AppColors.primary,
                size: 30,
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Dompet tidak ditemukan',
              style: TextStyle(
                color: AppColors.neutral900,
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Ubah pencarian atau filter untuk melihat dompet lainnya.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: AppColors.textSecondary,
                fontSize: 13,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
