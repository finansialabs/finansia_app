import 'dart:async';

import 'package:finansia_app/features/transaction/domain/entities/transaction_entity.dart';
import 'package:finansia_app/features/transaction/presentation/pages/transaction_detail_page.dart';
import 'package:finansia_app/features/transaction/presentation/providers/transaction_history_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('detail loading state renders without overflow', (tester) async {
    await tester.binding.setSurfaceSize(const Size(360, 800));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    final pendingDetail = Completer<TransactionEntity>();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          transactionDetailProvider('trx-1').overrideWith(
            (ref) => pendingDetail.future,
          ),
        ],
        child: const MaterialApp(
          home: TransactionDetailPage(transactionId: 'trx-1'),
        ),
      ),
    );

    expect(tester.takeException(), isNull);
  });
}
