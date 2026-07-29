import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../domain/entities/bill_entity.dart';

Color billStatusColor(BillStatus status) => switch (status) {
      BillStatus.scheduled => AppColors.info,
      BillStatus.dueSoon => AppColors.warning,
      BillStatus.overdue => AppColors.error,
      BillStatus.paid => AppColors.success,
    };

IconData billCategoryIcon(BillCategory category) => switch (category) {
      BillCategory.housing => Icons.home_rounded,
      BillCategory.subscription => Icons.subscriptions_rounded,
      BillCategory.utility => Icons.bolt_rounded,
      BillCategory.education => Icons.school_rounded,
      BillCategory.insurance => Icons.health_and_safety_rounded,
      BillCategory.other => Icons.receipt_long_rounded,
    };

Color billCategoryColor(BillCategory category) => switch (category) {
      BillCategory.housing => AppColors.purple,
      BillCategory.subscription => AppColors.info,
      BillCategory.utility => AppColors.warning,
      BillCategory.education => AppColors.teal,
      BillCategory.insurance => AppColors.success,
      BillCategory.other => AppColors.neutral500,
    };
