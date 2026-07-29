import 'package:finansia_app/features/analytics/domain/entities/analytics_export_request.dart';
import 'package:finansia_app/features/analytics/domain/entities/analytics_filter.dart';
import 'package:finansia_app/features/analytics/domain/entities/analytics_narrative.dart';
import 'package:finansia_app/features/analytics/domain/entities/analytics_report.dart';
import 'package:finansia_app/features/analytics/presentation/pages/analytics_export_page.dart';
import 'package:finansia_app/features/analytics/presentation/pages/analytics_page.dart';
import 'package:finansia_app/features/analytics/presentation/widgets/analytics_charts.dart';
import 'package:finansia_app/features/analytics/presentation/widgets/analytics_states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('analytics loading and data states render without overflow', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(360, 800));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(
      const ProviderScope(
        child: MaterialApp(home: AnalyticsPage()),
      ),
    );

    expect(find.byType(AnalyticsLoadingContent), findsOneWidget);
    expect(tester.takeException(), isNull);

    await tester.pump(const Duration(milliseconds: 400));
    await tester.pump();

    expect(find.text('Rekomendasi Finansia'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('export preview renders without overflow', (tester) async {
    await tester.binding.setSurfaceSize(const Size(360, 800));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(
      const MaterialApp(
        home: AnalyticsExportPage(request: _exportRequest),
      ),
    );

    expect(find.text('Preview Export'), findsOneWidget);
    expect(find.text('Ringkasan Laporan'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('expense category legend emits the selected category', (
    tester,
  ) async {
    AnalyticsBreakdown? selected;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: AnalyticsExpenseCategoryChart(
            items: const [
              AnalyticsBreakdown(
                id: 'food',
                label: 'Makanan',
                percentage: 60,
                amount: 600000,
              ),
              AnalyticsBreakdown(
                id: 'transport',
                label: 'Transportasi',
                percentage: 40,
                amount: 400000,
              ),
            ],
            onSelected: (item) => selected = item,
          ),
        ),
      ),
    );

    await tester.tap(find.text('Makanan'));

    expect(selected?.id, 'food');
    expect(tester.takeException(), isNull);
  });
}

const _report = AnalyticsReport(
  income: 10000000,
  expense: 7000000,
  trend: [],
  expenseCategories: [],
  incomeSources: [],
);

const _exportRequest = AnalyticsExportRequest(
  format: AnalyticsExportFormat.pdf,
  filter: AnalyticsFilter(),
  report: _report,
  narrative: AnalyticsNarrative(
    title: 'Arus Kas Sehat',
    message: 'Pertahankan pola keuangan saat ini.',
    tone: AnalyticsNarrativeTone.positive,
  ),
);
