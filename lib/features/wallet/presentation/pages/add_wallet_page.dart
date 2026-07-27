import 'package:flutter/material.dart';

import '../widgets/wallet_form.dart';

class AddWalletPage extends StatelessWidget {
  const AddWalletPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const WalletFormPage(
      title: 'Tambah Dompet',
      submitLabel: 'Tambah Dompet',
    );
  }
}
