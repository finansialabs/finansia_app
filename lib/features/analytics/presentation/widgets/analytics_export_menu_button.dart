import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../shared/presentation/widgets/app_glass_icon_button.dart';
import '../../domain/entities/analytics_export_request.dart';
import '../analytics_presenter.dart';

class AnalyticsExportMenuButton extends StatelessWidget {
  const AnalyticsExportMenuButton({
    required this.onSelected,
    super.key,
    this.enabled = true,
  });

  final ValueChanged<AnalyticsExportFormat> onSelected;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<AnalyticsExportFormat>(
      tooltip: 'Export laporan',
      enabled: enabled,
      onSelected: onSelected,
      position: PopupMenuPosition.under,
      child: const IgnorePointer(
        child: AppGlassIconButton(
          tooltip: 'Export laporan',
          icon: Icons.file_upload_outlined,
        ),
      ),
      itemBuilder: (context) => AnalyticsExportFormat.values
          .map(
            (format) => PopupMenuItem<AnalyticsExportFormat>(
              value: format,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    format == AnalyticsExportFormat.pdf
                        ? Icons.picture_as_pdf_outlined
                        : Icons.grid_on_rounded,
                    color: AppColors.neutral700,
                    size: 20,
                  ),
                  const SizedBox(width: 10),
                  Text(format.label),
                ],
              ),
            ),
          )
          .toList(),
    );
  }
}
