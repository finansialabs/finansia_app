import 'package:finansia_app/features/analytics/domain/entities/analytics_narrative.dart';
import 'package:finansia_app/features/analytics/domain/entities/analytics_report.dart';
import 'package:finansia_app/features/analytics/domain/usecases/build_analytics_narrative.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const useCase = BuildAnalyticsNarrative();

  test('returns a positive narrative for a saving ratio of at least 20%', () {
    final narrative = useCase(_report(income: 100, expense: 70));

    expect(narrative.tone, AnalyticsNarrativeTone.positive);
    expect(narrative.title, 'Arus Kas Sehat');
  });

  test('returns a caution narrative for negative cashflow', () {
    final narrative = useCase(_report(income: 80, expense: 100));

    expect(narrative.tone, AnalyticsNarrativeTone.caution);
  });

  test('returns a neutral narrative when the report is empty', () {
    final narrative = useCase(_report(income: 0, expense: 0));

    expect(narrative.tone, AnalyticsNarrativeTone.neutral);
    expect(narrative.title, 'Belum Ada Analisis');
  });
}

AnalyticsReport _report({required double income, required double expense}) {
  return AnalyticsReport(
    income: income,
    expense: expense,
    trend: const [],
    expenseCategories: const [],
    incomeSources: const [],
  );
}
