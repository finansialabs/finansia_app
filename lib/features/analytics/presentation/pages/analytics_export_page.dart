import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../shared/presentation/widgets/app_back_button.dart';
import '../../../../shared/presentation/widgets/app_clipped_sheet.dart';
import '../../../../shared/presentation/widgets/app_glass_icon_button.dart';
import '../../../../shared/presentation/widgets/app_glass_surface.dart';
import '../../../../shared/presentation/widgets/app_main_page_header.dart';
import '../../../../shared/utils/currency_formatter.dart';
import '../../domain/entities/analytics_export_request.dart';
import '../analytics_presenter.dart';

class AnalyticsExportPage extends StatelessWidget {
  const AnalyticsExportPage({required this.request, super.key});

  final AnalyticsExportRequest? request;

  @override
  Widget build(BuildContext context) {
    final exportRequest = request;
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
              AppMainPageHeader(
                title: 'Preview Export',
                leading: const AppBackButton(light: true),
                action: exportRequest == null
                    ? null
                    : AppGlassIconButton(
                        tooltip: 'Export laporan',
                        icon: Icons.file_download_outlined,
                        onPressed: () => _confirmExport(context, exportRequest),
                      ),
              ),
              if (exportRequest == null)
                const Expanded(child: _MissingExportRequest())
              else ...[
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 4, 20, 18),
                  child: _ExportIdentity(request: exportRequest),
                ),
                Expanded(
                  child: AppClippedSheet(
                    child: ListView(
                      padding: const EdgeInsets.fromLTRB(24, 28, 24, 40),
                      children: [
                        const Text(
                          'Ringkasan Laporan',
                          style: TextStyle(
                            color: AppColors.neutral900,
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 18),
                        _PreviewRow(
                          icon: Icons.date_range_rounded,
                          label: 'Periode',
                          value: exportRequest.filter.displayLabel,
                        ),
                        _PreviewRow(
                          icon: Icons.arrow_downward_rounded,
                          label: 'Pemasukan',
                          value: CurrencyFormatter.rupiah(
                            exportRequest.report.income,
                          ),
                          valueColor: AppColors.success,
                        ),
                        _PreviewRow(
                          icon: Icons.arrow_upward_rounded,
                          label: 'Pengeluaran',
                          value: CurrencyFormatter.rupiah(
                            exportRequest.report.expense,
                          ),
                          valueColor: AppColors.error,
                        ),
                        _PreviewRow(
                          icon: Icons.account_balance_wallet_outlined,
                          label: 'Selisih',
                          value: CurrencyFormatter.rupiah(
                            exportRequest.report.netCashflow.abs(),
                          ),
                        ),
                        const SizedBox(height: 24),
                        const Text(
                          'Isi Laporan',
                          style: TextStyle(
                            color: AppColors.neutral900,
                            fontSize: 15,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 12),
                        const _IncludedSection(label: 'Ringkasan arus kas'),
                        const _IncludedSection(label: 'Tren keuangan'),
                        const _IncludedSection(label: 'Kategori pengeluaran'),
                        const _IncludedSection(label: 'Sumber pemasukan'),
                        const _IncludedSection(label: 'Rekomendasi Finansia'),
                        const SizedBox(height: 24),
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: AppColors.neutral100,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                exportRequest.narrative.title,
                                style: const TextStyle(
                                  color: AppColors.neutral900,
                                  fontSize: 13,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                exportRequest.narrative.message,
                                style: const TextStyle(
                                  color: AppColors.neutral600,
                                  fontSize: 11,
                                  height: 1.5,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 28),
                        SizedBox(
                          height: 52,
                          child: FilledButton.icon(
                            onPressed: () =>
                                _confirmExport(context, exportRequest),
                            icon: const Icon(Icons.file_download_outlined),
                            label: Text(
                              'Export ${exportRequest.format.extension}',
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  void _confirmExport(BuildContext context, AnalyticsExportRequest request) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Laporan ${request.format.extension} siap diproses.',
        ),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}

class _ExportIdentity extends StatelessWidget {
  const _ExportIdentity({required this.request});

  final AnalyticsExportRequest request;

  @override
  Widget build(BuildContext context) {
    return AppGlassSurface(
      level: AppGlassLevel.prominent,
      radius: 24,
      blur: 16,
      color: AppColors.glassWhite.withValues(alpha: 0.28),
      borderColor: AppColors.glassWhite.withValues(alpha: 0.30),
      padding: const EdgeInsets.all(18),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: AppColors.glassWhite.withValues(alpha: 0.22),
              borderRadius: BorderRadius.circular(15),
            ),
            child: Icon(
              request.format == AnalyticsExportFormat.pdf
                  ? Icons.picture_as_pdf_outlined
                  : Icons.grid_on_rounded,
              color: AppColors.glassWhite,
              size: 25,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'File Laporan',
                  style: TextStyle(
                    color: AppColors.glassWhite70,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  'finansia_laporan${request.format.extension}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: AppColors.glassWhite,
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _PreviewRow extends StatelessWidget {
  const _PreviewRow({
    required this.icon,
    required this.label,
    required this.value,
    this.valueColor = AppColors.neutral900,
  });

  final IconData icon;
  final String label;
  final String value;
  final Color valueColor;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: AppColors.primary, size: 20),
          ),
          const SizedBox(width: 13),
          Expanded(
            child: Text(
              label,
              style: const TextStyle(
                color: AppColors.neutral600,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Flexible(
            child: Text(
              value,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.right,
              style: TextStyle(
                color: valueColor,
                fontSize: 13,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _IncludedSection extends StatelessWidget {
  const _IncludedSection({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 7),
      child: Row(
        children: [
          const Icon(
            Icons.check_circle_rounded,
            color: AppColors.success,
            size: 19,
          ),
          const SizedBox(width: 10),
          Text(
            label,
            style: const TextStyle(
              color: AppColors.neutral700,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _MissingExportRequest extends StatelessWidget {
  const _MissingExportRequest();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        'Data preview export tidak tersedia.',
        style: TextStyle(
          color: AppColors.glassWhite,
          fontSize: 14,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
