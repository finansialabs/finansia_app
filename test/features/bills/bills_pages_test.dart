import 'package:finansia_app/features/bills/presentation/pages/add_bill_page.dart';
import 'package:finansia_app/features/bills/presentation/pages/bill_calendar_page.dart';
import 'package:finansia_app/features/bills/presentation/pages/bill_detail_page.dart';
import 'package:finansia_app/features/bills/presentation/pages/bills_list_page.dart';
import 'package:finansia_app/features/bills/presentation/widgets/bills_states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  Future<void> setPhoneViewport(WidgetTester tester) async {
    await tester.binding.setSurfaceSize(const Size(360, 800));
    addTearDown(() => tester.binding.setSurfaceSize(null));
  }

  testWidgets('bills list renders loading and data without overflow', (
    tester,
  ) async {
    await setPhoneViewport(tester);
    await tester.pumpWidget(
      const ProviderScope(child: MaterialApp(home: BillsListPage())),
    );

    expect(find.byIcon(Icons.arrow_back_rounded), findsOneWidget);
    expect(find.byType(BillsLoadingState), findsOneWidget);
    expect(tester.takeException(), isNull);

    await tester.pump(const Duration(milliseconds: 400));
    await tester.pump();

    expect(find.text('Tagihan Belum Lunas'), findsOneWidget);
    expect(find.text('Listrik Rumah'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('calendar renders month grid without overflow', (tester) async {
    await setPhoneViewport(tester);
    await tester.pumpWidget(
      const ProviderScope(child: MaterialApp(home: BillCalendarPage())),
    );

    await tester.pump(const Duration(milliseconds: 400));
    await tester.pump();

    expect(find.text('Kalender Tagihan'), findsOneWidget);
    expect(find.text('Sen'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('add bill keeps submit disabled until required input exists', (
    tester,
  ) async {
    await setPhoneViewport(tester);
    await tester.pumpWidget(
      const ProviderScope(child: MaterialApp(home: AddBillPage())),
    );
    await tester.drag(
      find.byType(ListView),
      const Offset(0, -1400),
    );
    await tester.pump();

    final button = tester.widget<FilledButton>(
      find.widgetWithText(FilledButton, 'Simpan Tagihan'),
    );
    expect(button.onPressed, isNull);
    expect(tester.takeException(), isNull);

    await tester.pump(const Duration(milliseconds: 400));
  });

  testWidgets('bill detail renders data without overflow', (tester) async {
    await setPhoneViewport(tester);
    await tester.pumpWidget(
      const ProviderScope(
        child: MaterialApp(
          home: BillDetailPage(billId: 'bill-electricity'),
        ),
      ),
    );

    await tester.pump(const Duration(milliseconds: 500));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pump();

    expect(find.text('Listrik Rumah'), findsOneWidget);
    expect(find.text('Tandai Lunas'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
