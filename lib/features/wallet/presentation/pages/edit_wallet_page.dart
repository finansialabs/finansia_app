import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../shared/presentation/widgets/app_confirmation_dialog.dart';
import '../../../../shared/presentation/widgets/app_glass_icon_button.dart';
import '../../data/models/wallet_data.dart';
import '../models/wallet_edit_result.dart';
import '../widgets/wallet_form.dart';

class EditWalletPage extends StatelessWidget {
  const EditWalletPage({required this.wallet, super.key});

  final WalletData wallet;

  @override
  Widget build(BuildContext context) {
    return WalletFormPage(
      title: 'Edit Dompet',
      submitLabel: 'Simpan Perubahan',
      initialWallet: wallet,
      headerAction: AppGlassIconButton(
        tooltip: 'Hapus dompet',
        onPressed: () => _confirmDelete(context),
        icon: Icons.delete_outline_rounded,
      ),
    );
  }

  Future<void> _confirmDelete(BuildContext context) async {
    final shouldDelete = await showAppConfirmationDialog(
      context: context,
      title: 'Hapus Dompet',
      message: 'Apakah Anda yakin ingin menghapus dompet tersebut?',
      confirmColor: AppColors.error,
    );

    if (!context.mounted || !shouldDelete) return;
    context.pop(
      WalletDeletedResult(
        walletId: wallet.id,
        walletName: wallet.name,
      ),
    );
  }
}
