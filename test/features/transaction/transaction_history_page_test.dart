import 'package:finansia_app/features/transaction/domain/entities/transaction_entity.dart';
import 'package:finansia_app/features/transaction/presentation/pages/transaction_history_page.dart';
import 'package:finansia_app/features/transaction/presentation/providers/transaction_history_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('applies route filters after the first frame', (tester) async {
    await tester.binding.setSurfaceSize(const Size(360, 800));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(
      const ProviderScope(
        child: MaterialApp(
          home: TransactionHistoryPage(
            initialType: TransactionType.expense,
            initialQuery: 'Makanan',
          ),
        ),
      ),
    );

    await tester.pump();
    final container = ProviderScope.containerOf(
      tester.element(find.byType(TransactionHistoryPage)),
    );
    final state = container.read(transactionHistoryControllerProvider);

    expect(state.filter.type, TransactionType.expense);
    expect(state.filter.query, 'Makanan');
    expect(tester.takeException(), isNull);

    await tester.pump(const Duration(milliseconds: 500));
    await tester.pump();
  });
}
