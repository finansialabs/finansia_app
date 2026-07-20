import 'dart:math';

import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../shared/presentation/widgets/app_back_button.dart';
import '../../data/models/kpr_result_data.dart';
import '../widgets/kpr_input_form.dart';
import '../widgets/kpr_result_card.dart';

class KprCalculatorPage extends StatefulWidget {
  const KprCalculatorPage({super.key});

  @override
  State<KprCalculatorPage> createState() => _KprCalculatorPageState();
}

class _KprCalculatorPageState extends State<KprCalculatorPage> {
  final TextEditingController _hargaController =
      TextEditingController(text: '500000000');
  final TextEditingController _bungaController =
      TextEditingController(text: '5.0');

  double _dpPersen = 20.0;
  int _tenorTahun = 15;

  KprResultData _resultData = const KprResultData(
    cicilanPerBulan: 0,
    pokokKredit: 0,
    totalBunga: 0,
    totalPembayaran: 0,
  );

  @override
  void initState() {
    super.initState();
    _calculateKpr();
  }

  @override
  void dispose() {
    _hargaController.dispose();
    _bungaController.dispose();
    super.dispose();
  }

  void _calculateKpr() {
    final double hargaProperti = double.tryParse(
          _hargaController.text.replaceAll(RegExp(r'[^0-9]'), ''),
        ) ??
        0;
    final double bungaTahunan =
        double.tryParse(_bungaController.text.replaceAll(',', '.')) ?? 0;

    final double dpNominal = hargaProperti * (_dpPersen / 100);
    final double pokokKredit = hargaProperti - dpNominal;
    final double sukuBungaBulanan = (bungaTahunan / 100) / 12;
    final int totalBulan = _tenorTahun * 12;

    double cicilanPerBulan = 0;
    if (sukuBungaBulanan > 0 && pokokKredit > 0) {
      final double factor = pow(1 + sukuBungaBulanan, totalBulan).toDouble();
      cicilanPerBulan =
          pokokKredit * (sukuBungaBulanan * factor) / (factor - 1);
    } else if (pokokKredit > 0) {
      cicilanPerBulan = pokokKredit / totalBulan;
    }

    final double totalPembayaran = cicilanPerBulan * totalBulan;
    final double totalBunga = totalPembayaran - pokokKredit;

    setState(() {
      _resultData = KprResultData(
        cicilanPerBulan: cicilanPerBulan,
        pokokKredit: pokokKredit,
        totalBunga: totalBunga > 0 ? totalBunga : 0,
        totalPembayaran: totalPembayaran,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final bool canPop = ModalRoute.of(context)?.canPop ?? false;

    return Scaffold(
      backgroundColor: AppColors.transparent,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: AppColors.transparent,
        elevation: 0,
        centerTitle: true,
        iconTheme: const IconThemeData(color: AppColors.neutral900),
        leading: canPop ? const AppBackButton() : null,
        title: const Text(
          'Kalkulator KPR',
          style: TextStyle(
            color: AppColors.neutral900,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            KprResultCard(data: _resultData),
            const SizedBox(height: 32),
            KprInputForm(
              hargaController: _hargaController,
              bungaController: _bungaController,
              dpPersen: _dpPersen,
              onDpChanged: (val) => setState(() => _dpPersen = val),
              tenorTahun: _tenorTahun,
              onTenorChanged: (val) =>
                  setState(() => _tenorTahun = val.toInt()),
              onCalculate: _calculateKpr,
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}
