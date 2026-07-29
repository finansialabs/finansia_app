import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../shared/presentation/widgets/app_back_button.dart';
import '../../../../shared/presentation/widgets/app_clipped_sheet.dart';
import '../../../../shared/presentation/widgets/app_date_picker.dart';
import '../../../../shared/presentation/widgets/app_glass_icon_button.dart';
import '../../../../shared/presentation/widgets/app_glass_surface.dart';
import '../../../../shared/presentation/widgets/app_main_page_header.dart';
import '../../../../shared/presentation/widgets/app_segmented_control.dart';
import '../../../../shared/presentation/widgets/skeleton_shimmer.dart';
import '../../../../shared/utils/date_formatter.dart';
import '../../domain/entities/transaction_entity.dart';
import '../providers/transaction_history_controller.dart';
import '../providers/transaction_history_state.dart';
import '../widgets/transaction_history_item.dart';

class TransactionHistoryPage extends ConsumerStatefulWidget {
  const TransactionHistoryPage({
    super.key,
    this.initialType,
    this.initialQuery = '',
  });

  final TransactionType? initialType;
  final String initialQuery;

  @override
  ConsumerState<TransactionHistoryPage> createState() =>
      _TransactionHistoryPageState();
}

class _TransactionHistoryPageState
    extends ConsumerState<TransactionHistoryPage> {
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _searchController = TextEditingController();
  Timer? _searchDebounce;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_handleScroll);
    _searchController.text = widget.initialQuery;
    if (widget.initialType != null || widget.initialQuery.isNotEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        ref.read(transactionHistoryControllerProvider.notifier).applyFilter(
              type: widget.initialType,
              query: widget.initialQuery,
            );
      });
    }
  }

  @override
  void dispose() {
    _searchDebounce?.cancel();
    _scrollController
      ..removeListener(_handleScroll)
      ..dispose();
    _searchController.dispose();
    super.dispose();
  }

  void _handleScroll() {
    if (!_scrollController.hasClients) return;
    final position = _scrollController.position;
    if (position.pixels >= position.maxScrollExtent - 240) {
      ref.read(transactionHistoryControllerProvider.notifier).loadMore();
    }
  }

  void _handleSearchChanged(String value) {
    _searchDebounce?.cancel();
    _searchDebounce = Timer(const Duration(milliseconds: 350), () {
      _resetScrollPosition();
      ref.read(transactionHistoryControllerProvider.notifier).setQuery(value);
    });
    setState(() {});
  }

  void _resetScrollPosition() {
    if (_scrollController.hasClients && _scrollController.offset > 0) {
      _scrollController.jumpTo(0);
    }
  }

  Future<void> _handleTypeChanged(TransactionType? type) async {
    _resetScrollPosition();
    await ref.read(transactionHistoryControllerProvider.notifier).setType(type);
  }

  Future<void> _clearDateRange() async {
    _resetScrollPosition();
    await ref
        .read(transactionHistoryControllerProvider.notifier)
        .clearDateRange();
  }

  Future<void> _selectDateRange() async {
    final filter = ref.read(transactionHistoryControllerProvider).filter;
    final initialRange = filter.hasDateRange
        ? DateTimeRange(start: filter.startDate!, end: filter.endDate!)
        : null;
    final range = await showAppDateRangePicker(
      context: context,
      initialDateRange: initialRange,
      lastDate: DateTime.now(),
    );
    if (!mounted || range == null) return;
    _resetScrollPosition();
    await ref
        .read(transactionHistoryControllerProvider.notifier)
        .setDateRange(range.start, range.end);
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(transactionHistoryControllerProvider);
    final controller = ref.read(transactionHistoryControllerProvider.notifier);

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
              const AppMainPageHeader(
                title: 'Riwayat Transaksi',
                leading: AppBackButton(light: true),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
                child: Column(
                  children: [
                    TextField(
                      controller: _searchController,
                      onChanged: _handleSearchChanged,
                      textInputAction: TextInputAction.search,
                      decoration: InputDecoration(
                        hintText: 'Cari transaksi atau dompet',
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
                                  _handleSearchChanged('');
                                },
                                icon: const Icon(Icons.close_rounded),
                              ),
                        filled: true,
                        fillColor: AppColors.background,
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 14,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: AppSegmentedControl<TransactionType?>(
                            selectedValue: state.filter.type,
                            onChanged: _handleTypeChanged,
                            items: const [
                              AppSegmentedControlItem<TransactionType?>(
                                value: null,
                                label: 'Semua',
                              ),
                              AppSegmentedControlItem<TransactionType?>(
                                value: TransactionType.expense,
                                label: 'Keluar',
                              ),
                              AppSegmentedControlItem<TransactionType?>(
                                value: TransactionType.income,
                                label: 'Masuk',
                              ),
                              AppSegmentedControlItem<TransactionType?>(
                                value: TransactionType.transfer,
                                label: 'Transfer',
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 10),
                        _DateFilterButton(
                          isActive: state.filter.hasDateRange,
                          onPressed: _selectDateRange,
                        ),
                      ],
                    ),
                    if (state.filter.hasDateRange) ...[
                      const SizedBox(height: 10),
                      _ActiveDateRange(
                        start: state.filter.startDate!,
                        end: state.filter.endDate!,
                        onClear: _clearDateRange,
                      ),
                    ],
                  ],
                ),
              ),
              Expanded(
                child: AppClippedSheet(
                  child: _HistoryBody(
                    state: state,
                    scrollController: _scrollController,
                    onRetry: controller.loadInitial,
                    onLoadMoreRetry: controller.loadMore,
                    onRefresh: controller.loadInitial,
                    onTransactionTap: (transaction) {
                      context.push(
                        '/transactions/detail',
                        extra: transaction.id,
                      );
                    },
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

class _DateFilterButton extends StatelessWidget {
  const _DateFilterButton({
    required this.isActive,
    required this.onPressed,
  });

  final bool isActive;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: 44,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          AppGlassIconButton(
            tooltip: 'Filter tanggal',
            onPressed: onPressed,
            icon: Icons.date_range_rounded,
            size: 44,
          ),
          if (isActive)
            Positioned(
              top: 3,
              right: 3,
              child: Container(
                width: 9,
                height: 9,
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: AppColors.glassWhite,
                    width: 1.5,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _ActiveDateRange extends StatelessWidget {
  const _ActiveDateRange({
    required this.start,
    required this.end,
    required this.onClear,
  });

  final DateTime start;
  final DateTime end;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    return AppGlassSurface(
      level: AppGlassLevel.subtle,
      height: 40,
      radius: 14,
      blur: 10,
      color: AppColors.glassWhite.withValues(alpha: 0.42),
      borderColor: AppColors.glassWhite.withValues(alpha: 0.52),
      padding: const EdgeInsets.only(left: 12, right: 4),
      child: Row(
        children: [
          const Icon(
            Icons.date_range_rounded,
            color: AppColors.glassWhite,
            size: 18,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              DateFormatter.dateRange(start, end),
              style: const TextStyle(
                color: AppColors.glassWhite,
                fontSize: 12,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          IconButton(
            tooltip: 'Hapus filter tanggal',
            onPressed: onClear,
            visualDensity: VisualDensity.compact,
            icon: const Icon(
              Icons.close_rounded,
              color: AppColors.glassWhite,
              size: 18,
            ),
          ),
        ],
      ),
    );
  }
}

class _HistoryBody extends StatelessWidget {
  const _HistoryBody({
    required this.state,
    required this.scrollController,
    required this.onRetry,
    required this.onLoadMoreRetry,
    required this.onRefresh,
    required this.onTransactionTap,
  });

  final TransactionHistoryState state;
  final ScrollController scrollController;
  final VoidCallback onRetry;
  final VoidCallback onLoadMoreRetry;
  final Future<void> Function() onRefresh;
  final ValueChanged<TransactionEntity> onTransactionTap;

  @override
  Widget build(BuildContext context) {
    switch (state.status) {
      case TransactionHistoryStatus.loading:
        return const _HistorySkeleton();
      case TransactionHistoryStatus.error:
        return _HistoryError(
          message: state.errorMessage ?? 'Gagal memuat transaksi.',
          onRetry: onRetry,
        );
      case TransactionHistoryStatus.data:
        if (state.transactions.isEmpty) return const _EmptyHistory();
        return RefreshIndicator(
          onRefresh: onRefresh,
          color: AppColors.primary,
          child: ListView.builder(
            controller: scrollController,
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(20, 28, 20, 112),
            itemCount: state.transactions.length +
                (state.isLoadingMore || state.errorMessage != null ? 1 : 0),
            itemBuilder: (context, index) {
              if (index == state.transactions.length) {
                if (state.errorMessage != null) {
                  return _LoadMoreError(onRetry: onLoadMoreRetry);
                }
                return const Padding(
                  padding: EdgeInsets.symmetric(vertical: 16),
                  child: Center(
                    child: CircularProgressIndicator(
                      color: AppColors.primary,
                      strokeWidth: 2,
                    ),
                  ),
                );
              }

              final transaction = state.transactions[index];
              final previous =
                  index == 0 ? null : state.transactions[index - 1];
              final showDate = previous == null ||
                  !_isSameDay(previous.date, transaction.date);

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (showDate) ...[
                    if (index > 0) const SizedBox(height: 16),
                    Text(
                      _dateGroupLabel(transaction.date),
                      style: const TextStyle(
                        color: AppColors.neutral600,
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 10),
                  ],
                  TransactionHistoryItem(
                    transaction: transaction,
                    onTap: () => onTransactionTap(transaction),
                  ),
                  const SizedBox(height: 10),
                ],
              );
            },
          ),
        );
    }
  }
}

class _LoadMoreError extends StatelessWidget {
  const _LoadMoreError({required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Center(
        child: TextButton.icon(
          onPressed: onRetry,
          icon: const Icon(Icons.refresh_rounded, size: 18),
          label: const Text('Muat lagi'),
        ),
      ),
    );
  }
}

class _HistorySkeleton extends StatelessWidget {
  const _HistorySkeleton();

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(20, 28, 20, 112),
      physics: const NeverScrollableScrollPhysics(),
      itemCount: 7,
      separatorBuilder: (context, index) => const SizedBox(height: 10),
      itemBuilder: (context, index) => const SkeletonShimmer(
        height: 76,
        borderRadius: 16,
      ),
    );
  }
}

class _HistoryError extends StatelessWidget {
  const _HistoryError({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.error_outline_rounded,
              color: AppColors.error,
              size: 44,
            ),
            const SizedBox(height: 12),
            Text(
              message,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: AppColors.neutral700,
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh_rounded),
              label: const Text('Coba Lagi'),
            ),
          ],
        ),
      ),
    );
  }
}

class _EmptyHistory extends StatelessWidget {
  const _EmptyHistory();

  @override
  Widget build(BuildContext context) {
    // TODO(Fase 3A): Replace fallback icon after transaction_empty.json exists.
    return const Center(
      child: Padding(
        padding: EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.receipt_long_outlined,
              color: AppColors.neutral400,
              size: 52,
            ),
            SizedBox(height: 14),
            Text(
              'Belum ada transaksi',
              style: TextStyle(
                color: AppColors.neutral900,
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
            ),
            SizedBox(height: 6),
            Text(
              'Ubah pencarian atau filter untuk melihat transaksi lainnya.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: AppColors.neutral500,
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

bool _isSameDay(DateTime first, DateTime second) {
  return first.year == second.year &&
      first.month == second.month &&
      first.day == second.day;
}

String _dateGroupLabel(DateTime date) {
  final now = DateTime.now();
  final today = DateTime(now.year, now.month, now.day);
  final value = DateTime(date.year, date.month, date.day);
  if (value == today) return 'Hari Ini';
  if (value == today.subtract(const Duration(days: 1))) return 'Kemarin';
  return DateFormatter.mediumDate(date);
}
