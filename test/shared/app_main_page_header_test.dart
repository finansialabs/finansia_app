import 'package:finansia_app/shared/presentation/widgets/app_main_page_header.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('main layout aligns title left and omits back button', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: SizedBox(
            width: 360,
            child: AppMainPageHeader(
              title: 'Dompet',
              action: SizedBox.square(dimension: 40),
            ),
          ),
        ),
      ),
    );

    expect(find.byIcon(Icons.arrow_back_rounded), findsNothing);
    expect(tester.getTopLeft(find.text('Dompet')).dx, 24);
    expect(tester.takeException(), isNull);
  });

  testWidgets('detail layout centers title and includes back button', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: SizedBox(
            width: 360,
            child: AppMainPageHeader.detail(
              title: 'Tagihan',
              detailSideWidth: 88,
              action: SizedBox(width: 88, height: 40),
            ),
          ),
        ),
      ),
    );

    expect(find.byIcon(Icons.arrow_back_rounded), findsOneWidget);
    expect(tester.getCenter(find.text('Tagihan')).dx, 180);
    expect(tester.takeException(), isNull);
  });

  testWidgets('detail back button pops the current route', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (context) => Scaffold(
            body: TextButton(
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const Scaffold(
                    body: AppMainPageHeader.detail(title: 'Detail'),
                  ),
                ),
              ),
              child: const Text('Buka'),
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.text('Buka'));
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.arrow_back_rounded));
    await tester.pumpAndSettle();

    expect(find.text('Buka'), findsOneWidget);
    expect(find.text('Detail'), findsNothing);
  });
}
