import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../utils/rupiah_input_formatter.dart';

class AppRupiahAmountField extends StatelessWidget {
  const AppRupiahAmountField({
    required this.controller,
    super.key,
    this.semanticLabel = 'Nominal transaksi',
    this.availableWidth,
  });

  final TextEditingController controller;
  final String semanticLabel;
  final double? availableWidth;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<TextEditingValue>(
      valueListenable: controller,
      builder: (context, value, child) {
        final digitCount = value.text.replaceAll('.', '').length;
        final effectiveWidth = availableWidth ??
            (MediaQuery.sizeOf(context).width - 48).clamp(0, double.infinity);
        final amountFontSize = _fontSizeForValue(
          context: context,
          formattedValue: value.text,
          digitCount: digitCount,
          availableWidth: effectiveWidth,
        );

        return Semantics(
          textField: true,
          label: semanticLabel,
          child: SizedBox(
            width: double.infinity,
            height: 52,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const Text(
                  'Rp',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: AppColors.glassWhite,
                  ),
                ),
                const SizedBox(width: 8),
                Flexible(
                  fit: FlexFit.loose,
                  child: IntrinsicWidth(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(minWidth: 24),
                      child: TextField(
                        controller: controller,
                        keyboardType: TextInputType.number,
                        inputFormatters: const [RupiahInputFormatter()],
                        maxLines: 1,
                        cursorColor: AppColors.glassWhite,
                        style: TextStyle(
                          fontSize: amountFontSize,
                          fontWeight: FontWeight.bold,
                          color: AppColors.glassWhite,
                        ),
                        decoration: InputDecoration(
                          hintText: '0',
                          hintStyle: TextStyle(
                            color: AppColors.glassWhite70,
                            fontSize: amountFontSize,
                            fontWeight: FontWeight.bold,
                          ),
                          border: InputBorder.none,
                          isDense: true,
                          contentPadding: EdgeInsets.zero,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

double _fontSizeForValue({
  required BuildContext context,
  required String formattedValue,
  required int digitCount,
  required double availableWidth,
}) {
  if (digitCount <= 11) return 40;

  const baseFontSize = 40.0;
  const prefixGap = 8.0;
  const cursorAllowance = 6.0;
  final fontFamily = Theme.of(context).textTheme.bodyLarge?.fontFamily;
  final prefixPainter = TextPainter(
    text: TextSpan(
      text: 'Rp',
      style: TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.bold,
        fontFamily: fontFamily,
      ),
    ),
    maxLines: 1,
    textDirection: TextDirection.ltr,
  )..layout();
  final amountPainter = TextPainter(
    text: TextSpan(
      text: formattedValue,
      style: TextStyle(
        fontSize: baseFontSize,
        fontWeight: FontWeight.bold,
        fontFamily: fontFamily,
      ),
    ),
    maxLines: 1,
    textDirection: TextDirection.ltr,
  )..layout();

  final amountWidth =
      availableWidth - prefixPainter.width - prefixGap - cursorAllowance;
  if (amountPainter.width <= amountWidth) return baseFontSize;

  final scale = amountWidth / amountPainter.width;
  return (baseFontSize * scale).clamp(16, baseFontSize).toDouble();
}
