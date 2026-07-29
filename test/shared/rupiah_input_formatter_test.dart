import 'package:finansia_app/shared/presentation/widgets/app_rupiah_amount_field.dart';
import 'package:finansia_app/shared/utils/rupiah_input_formatter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const formatter = RupiahInputFormatter();

  group('RupiahInputFormatter', () {
    test('groups thousands while the user types', () {
      expect(_format(formatter, '1000'), '1.000');
      expect(_format(formatter, '100000'), '100.000');
      expect(_format(formatter, '123456789012'), '123.456.789.012');
    });

    test('normalizes leading zeroes and supports clearing the field', () {
      expect(_format(formatter, '0001000'), '1.000');
      expect(_format(formatter, ''), isEmpty);
    });
  });

  testWidgets('amount text shrinks after eleven digits', (tester) async {
    final controller = TextEditingController(text: '123.456.789.012');
    addTearDown(controller.dispose);

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SizedBox(
            width: 336,
            child: AppRupiahAmountField(
              controller: controller,
              availableWidth: 336,
            ),
          ),
        ),
      ),
    );

    final field = tester.widget<TextField>(find.byType(TextField));
    expect(field.style?.fontSize, lessThan(40));
    expect(field.style?.fontSize, greaterThanOrEqualTo(16));
  });
}

String _format(RupiahInputFormatter formatter, String value) {
  return formatter
      .formatEditUpdate(
        TextEditingValue.empty,
        TextEditingValue(
          text: value,
          selection: TextSelection.collapsed(offset: value.length),
        ),
      )
      .text;
}
