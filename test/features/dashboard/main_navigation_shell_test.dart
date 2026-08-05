import 'package:finansia_app/features/analytics/presentation/pages/analytics_page.dart';
import 'package:finansia_app/features/transaction/presentation/pages/transaction_page.dart';
import 'package:finansia_app/features/transaction/presentation/widgets/expense_form.dart';
import 'package:finansia_app/features/wallet/presentation/pages/wallet_page.dart';
import 'package:finansia_app/shared/design_system/app_navigation_metrics.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  Future<void> setPhoneViewport(WidgetTester tester) async {
    await tester.binding.setSurfaceSize(const Size(360, 800));
    addTearDown(() => tester.binding.setSurfaceSize(null));
  }

  test('AI Scan FAB protrudes one quarter above the bottom navigation', () {
    expect(AppNavigationMetrics.floatingActionSize, 52);
    expect(
      AppNavigationMetrics.floatingActionProtrusion,
      AppNavigationMetrics.floatingActionSize / 4,
    );
    expect(AppNavigationMetrics.bottomViewportInset, 85);
  });

  testWidgets('standalone main modules use detail headers', (tester) async {
    await setPhoneViewport(tester);

    await tester.pumpWidget(
      const MaterialApp(home: TransactionPage()),
    );
    expect(find.byIcon(Icons.arrow_back_rounded), findsOneWidget);

    await tester.pumpWidget(
      const ProviderScope(child: MaterialApp(home: AnalyticsPage())),
    );
    expect(find.byIcon(Icons.arrow_back_rounded), findsOneWidget);
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pump();

    await tester.pumpWidget(
      const MaterialApp(home: WalletPage()),
    );
    expect(find.byIcon(Icons.arrow_back_rounded), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('bottom navigation modules use main headers and safe clearance', (
    tester,
  ) async {
    await setPhoneViewport(tester);

    await tester.pumpWidget(
      const MaterialApp(
        home: TransactionPage(isBottomNavigationActive: true),
      ),
    );
    expect(find.byIcon(Icons.arrow_back_rounded), findsNothing);
    expect(
      tester.widget<ExpenseForm>(find.byType(ExpenseForm)).bottomContentPadding,
      AppNavigationMetrics.contentEndPadding,
    );
    expect(
      tester.widget<ExpenseForm>(find.byType(ExpenseForm)).buttonTopSpacing,
      24,
    );
    expect(
      find.byKey(const ValueKey('transaction-content-clip')),
      findsOneWidget,
    );
    final transactionClearance = tester.widget<Padding>(
      find.byKey(
        const ValueKey('transaction-bottom-navigation-clearance'),
      ),
    );
    expect(
      (transactionClearance.padding as EdgeInsets).bottom,
      AppNavigationMetrics.bottomViewportInset,
    );

    await tester.pumpWidget(
      const ProviderScope(
        child: MaterialApp(
          home: AnalyticsPage(isBottomNavigationActive: true),
        ),
      ),
    );
    expect(find.byIcon(Icons.arrow_back_rounded), findsNothing);
    final analyticsList = tester.widget<ListView>(find.byType(ListView).first);
    expect(
      (analyticsList.padding! as EdgeInsets).bottom,
      AppNavigationMetrics.contentEndPadding,
    );
    final analyticsClearance = tester.widget<Padding>(
      find.byKey(const ValueKey('analytics-bottom-navigation-clearance')),
    );
    expect(
      (analyticsClearance.padding as EdgeInsets).bottom,
      AppNavigationMetrics.bottomViewportInset,
    );
    expect(
      find.byKey(const ValueKey('analytics-content-clip')),
      findsOneWidget,
    );
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pump();

    await tester.pumpWidget(
      const MaterialApp(
        home: WalletPage(isBottomNavigationActive: true),
      ),
    );
    expect(find.byIcon(Icons.arrow_back_rounded), findsNothing);
    final walletList = tester.widget<ListView>(find.byType(ListView).first);
    expect(
      (walletList.padding! as EdgeInsets).bottom,
      AppNavigationMetrics.contentEndPadding,
    );
    final walletClearance = tester.widget<Padding>(
      find.byKey(const ValueKey('wallet-bottom-navigation-clearance')),
    );
    expect(
      (walletClearance.padding as EdgeInsets).bottom,
      AppNavigationMetrics.bottomViewportInset,
    );
    expect(
      find.byKey(const ValueKey('wallet-content-clip')),
      findsOneWidget,
    );
    expect(tester.takeException(), isNull);
  });
}
