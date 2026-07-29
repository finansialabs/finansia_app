import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../shared/presentation/widgets/app_balance_hero_card.dart';
import '../../../../shared/presentation/widgets/app_back_button.dart';
import '../../../../shared/presentation/widgets/app_glass_icon_button.dart';
import '../../../../shared/presentation/widgets/skeleton_shimmer.dart';
import '../../../../shared/utils/currency_formatter.dart';
import '../../../../shared/utils/date_formatter.dart';
import '../../../../shared/utils/sensitive_value_masker.dart';
import '../../data/models/wallet_data.dart';
import '../../data/models/wallet_mutation_data.dart';
import '../mock/mock_wallet_data.dart';
import '../models/wallet_edit_result.dart';
import '../widgets/wallet_brand_mark.dart';

class WalletDetailPage extends StatefulWidget {
  const WalletDetailPage({
    required this.wallet,
    this.initialSensitiveDataVisible = true,
    super.key,
  });

  final WalletData wallet;
  final bool initialSensitiveDataVisible;

  @override
  State<WalletDetailPage> createState() => _WalletDetailPageState();
}

class _WalletDetailPageState extends State<WalletDetailPage> {
  static const int _pageSize = 20;

  final ScrollController _scrollController = ScrollController();
  late final List<WalletMutationData> _mutations;
  late WalletData _wallet;
  int _visibleCount = _pageSize;
  bool _isLoadingMore = false;
  late bool _isSensitiveDataVisible;

  @override
  void initState() {
    super.initState();
    _wallet = widget.wallet;
    _isSensitiveDataVisible = widget.initialSensitiveDataVisible;
    _mutations = mockWalletMutations(widget.wallet.id);
    _visibleCount = math.min(_pageSize, _mutations.length);
    _scrollController.addListener(_handleScroll);
  }

  @override
  void dispose() {
    _scrollController
      ..removeListener(_handleScroll)
      ..dispose();
    super.dispose();
  }

  void _handleScroll() {
    if (!_scrollController.hasClients ||
        _isLoadingMore ||
        _visibleCount >= _mutations.length) {
      return;
    }

    final position = _scrollController.position;
    if (position.pixels >= position.maxScrollExtent - 180) {
      _loadMore();
    }
  }

  Future<void> _loadMore() async {
    setState(() => _isLoadingMore = true);
    await Future<void>.delayed(const Duration(milliseconds: 350));
    if (!mounted) return;

    setState(() {
      _visibleCount = math.min(_visibleCount + _pageSize, _mutations.length);
      _isLoadingMore = false;
    });
  }

  Future<void> _editWallet() async {
    final result = await context.push<Object?>(
      '/wallet/edit',
      extra: _wallet,
    );
    if (!mounted || result == null) return;

    if (result is WalletDeletedResult) {
      context.pop(result);
      return;
    }

    if (result is! WalletData) return;

    setState(() => _wallet = result);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Perubahan dompet berhasil disimpan'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _close() => context.pop(_wallet);

  @override
  Widget build(BuildContext context) {
    final accountNumber = _isSensitiveDataVisible
        ? _wallet.accountNumber
        : _wallet.type == WalletType.cash
            ? 'Cash'
            : SensitiveValueMasker.digits(_wallet.accountNumber);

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
              Padding(
                padding: const EdgeInsets.fromLTRB(8, 8, 12, 12),
                child: Row(
                  children: [
                    AppBackButton(light: true, onPressed: _close),
                    const Expanded(
                      child: Text(
                        'Detail Dompet',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: AppColors.glassWhite,
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    AppGlassIconButton(
                      tooltip: 'Edit dompet',
                      onPressed: _editWallet,
                      icon: Icons.edit_rounded,
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: AppBalanceHeroCard(
                  label: _wallet.isCreditCard
                      ? 'Tagihan Berjalan'
                      : _wallet.type.label,
                  amount: CurrencyFormatter.rupiah(_wallet.balance.abs()),
                  isAmountVisible: _isSensitiveDataVisible,
                  onVisibilityToggle: () {
                    setState(() {
                      _isSensitiveDataVisible = !_isSensitiveDataVisible;
                    });
                  },
                  footer: Row(
                    children: [
                      Expanded(
                        child: Text(
                          _wallet.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: AppColors.glassWhite,
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Text(
                        accountNumber,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.right,
                        style: const TextStyle(
                          color: AppColors.glassWhite70,
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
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
                        padding: const EdgeInsets.fromLTRB(24, 28, 24, 18),
                        child: Column(
                          children: [
                            _WalletMetadata(
                              wallet: _wallet,
                              isSensitiveDataVisible: _isSensitiveDataVisible,
                            ),
                            const SizedBox(height: 24),
                            const Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    'Mutasi Dompet',
                                    style: TextStyle(
                                      color: AppColors.neutral900,
                                      fontSize: 18,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                                Text(
                                  'Terbaru',
                                  style: TextStyle(
                                    color: AppColors.textSecondary,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      Expanded(
                        child: ListView.builder(
                          controller: _scrollController,
                          padding: const EdgeInsets.fromLTRB(24, 0, 24, 32),
                          itemCount: _visibleCount + (_isLoadingMore ? 1 : 0),
                          itemBuilder: (context, index) {
                            if (index == _visibleCount) {
                              return const Column(
                                children: [
                                  ListTileSkeleton(),
                                  ListTileSkeleton(),
                                ],
                              );
                            }

                            return _MutationTile(
                              mutation: _mutations[index],
                            );
                          },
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

class _WalletMetadata extends StatelessWidget {
  const _WalletMetadata({
    required this.wallet,
    required this.isSensitiveDataVisible,
  });

  final WalletData wallet;
  final bool isSensitiveDataVisible;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _WalletLogoMetadata(wallet: wallet),
        ),
        Container(
          width: 1,
          height: 38,
          color: AppColors.neutral200,
        ),
        Expanded(
          child: _MetadataItem(
            label: 'Nomor Rekening',
            value: isSensitiveDataVisible || wallet.type == WalletType.cash
                ? wallet.accountNumber
                : SensitiveValueMasker.digits(wallet.accountNumber),
          ),
        ),
      ],
    );
  }
}

class _WalletLogoMetadata extends StatelessWidget {
  const _WalletLogoMetadata({required this.wallet});

  final WalletData wallet;

  @override
  Widget build(BuildContext context) {
    return WalletBrandMark(
      logoAsset: wallet.logoAsset,
      fallbackIcon: wallet.icon,
      fallbackColor: wallet.color,
      width: 104,
      height: 44,
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
      radius: 8,
      logoWidth: 92,
      logoHeight: 30,
    );
  }
}

class _MetadataItem extends StatelessWidget {
  const _MetadataItem({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          label,
          style: const TextStyle(
            color: AppColors.textSecondary,
            fontSize: 11,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            color: AppColors.neutral900,
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

class _MutationTile extends StatelessWidget {
  const _MutationTile({required this.mutation});

  final WalletMutationData mutation;

  @override
  Widget build(BuildContext context) {
    final color = mutation.isIncome ? AppColors.success : AppColors.error;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 11),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(mutation.icon, color: color, size: 21),
          ),
          const SizedBox(width: 13),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  mutation.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: AppColors.neutral900,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  '${mutation.category} . ${DateFormatter.mediumDate(mutation.date)}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          Text(
            CurrencyFormatter.signedRupiah(
              mutation.amount,
              isPositive: mutation.isIncome,
            ),
            style: TextStyle(
              color: color,
              fontSize: 12,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
