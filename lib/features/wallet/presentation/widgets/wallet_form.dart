import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../shared/presentation/widgets/app_back_button.dart';
import '../../../../shared/presentation/widgets/app_clipped_sheet.dart';
import '../../../../shared/utils/currency_formatter.dart';
import '../../data/models/wallet_data.dart';
import '../constants/wallet_institutions.dart';
import 'wallet_brand_mark.dart';

class WalletFormPage extends StatefulWidget {
  const WalletFormPage({
    required this.title,
    required this.submitLabel,
    this.initialWallet,
    this.headerAction,
    super.key,
  });

  final String title;
  final String submitLabel;
  final WalletData? initialWallet;
  final Widget? headerAction;

  @override
  State<WalletFormPage> createState() => _WalletFormPageState();
}

class _WalletFormPageState extends State<WalletFormPage> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  late final TextEditingController _nameController;
  late final TextEditingController _accountNumberController;
  late final TextEditingController _balanceController;
  late final TextEditingController _noteController;
  late WalletType _selectedType;
  WalletInstitutionOption? _selectedInstitution;

  bool get _isEditing => widget.initialWallet != null;
  WalletAccountNumberRule get _accountNumberRule =>
      walletAccountNumberRuleFor(_selectedType, _selectedInstitution);

  @override
  void initState() {
    super.initState();
    final wallet = widget.initialWallet;
    _selectedType = wallet?.type ?? WalletType.cash;
    _selectedInstitution = _findInitialInstitution(wallet);
    _nameController = TextEditingController(text: wallet?.name ?? '');
    _accountNumberController = TextEditingController(
      text: wallet?.type == WalletType.cash ? '' : wallet?.accountNumber ?? '',
    );
    _balanceController = TextEditingController(
      text: wallet == null
          ? ''
          : CurrencyFormatter.rupiah(wallet.balance.abs()).replaceFirst(
              'Rp ',
              '',
            ),
    );
    _noteController = TextEditingController(text: wallet?.note ?? '');
  }

  @override
  void dispose() {
    _nameController.dispose();
    _accountNumberController.dispose();
    _balanceController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  void _submit() {
    FocusScope.of(context).unfocus();
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final rawBalance = double.parse(
      _balanceController.text.replaceAll('.', ''),
    );
    final balance =
        _selectedType == WalletType.creditCard ? -rawBalance : rawBalance;
    final wallet = WalletData(
      id: widget.initialWallet?.id ??
          'wallet-${DateTime.now().microsecondsSinceEpoch}',
      name: _nameController.text.trim(),
      balance: balance,
      type: _selectedType,
      accountNumber: _selectedType == WalletType.cash
          ? 'Cash'
          : _accountNumberController.text.trim(),
      institution: _selectedInstitution?.name ?? '',
      note: _noteController.text.trim(),
      logoAsset: _selectedInstitution?.logoAsset,
      color: _selectedInstitution?.primaryColor ?? _colorForType(_selectedType),
      icon: _iconForType(_selectedType),
    );

    context.pop(wallet);
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: AppColors.transparent,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
      ),
      child: Scaffold(
        backgroundColor: AppColors.transparent,
        body: SafeArea(
          bottom: false,
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.fromLTRB(
                  8,
                  8,
                  widget.headerAction == null ? 56 : 12,
                  14,
                ),
                child: Row(
                  children: [
                    const AppBackButton(light: true),
                    Expanded(
                      child: Text(
                        widget.title,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: AppColors.glassWhite,
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    if (widget.headerAction != null) widget.headerAction!,
                  ],
                ),
              ),
              Expanded(
                child: AppClippedSheet(
                  child: Form(
                    key: _formKey,
                    child: ListView(
                      physics: const ClampingScrollPhysics(),
                      keyboardDismissBehavior:
                          ScrollViewKeyboardDismissBehavior.onDrag,
                      padding: const EdgeInsets.fromLTRB(24, 30, 24, 36),
                      children: [
                        const _FieldLabel('Jenis Aset'),
                        const SizedBox(height: 12),
                        _WalletTypeGrid(
                          selectedType: _selectedType,
                          onChanged: _handleTypeChanged,
                        ),
                        const SizedBox(height: 26),
                        const _FieldLabel('Nama Dompet'),
                        const SizedBox(height: 8),
                        TextFormField(
                          controller: _nameController,
                          maxLength: 30,
                          textInputAction: TextInputAction.next,
                          decoration: _inputDecoration(
                            hintText: 'Contoh: Rekening Gaji',
                            icon: Icons.wallet_rounded,
                            hideCounter: true,
                          ),
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return 'Nama dompet wajib diisi';
                            }
                            return null;
                          },
                        ),
                        if (_selectedType != WalletType.cash) ...[
                          const SizedBox(height: 20),
                          _FieldLabel(
                            _selectedType == WalletType.eWallet
                                ? 'Nama E-Wallet'
                                : 'Nama Bank',
                          ),
                          const SizedBox(height: 8),
                          DropdownButtonFormField<WalletInstitutionOption>(
                            key: ValueKey(_selectedType),
                            initialValue: _selectedInstitution,
                            isExpanded: true,
                            menuMaxHeight: 360,
                            icon: const Icon(
                              Icons.keyboard_arrow_down_rounded,
                              color: AppColors.neutral500,
                            ),
                            decoration: _inputDecoration(
                              hintText: _selectedType == WalletType.eWallet
                                  ? 'Pilih e-wallet'
                                  : 'Pilih bank',
                              icon: _selectedType == WalletType.eWallet
                                  ? Icons.phone_android_rounded
                                  : Icons.account_balance_rounded,
                            ),
                            items: walletInstitutionsFor(_selectedType)
                                .map((institution) {
                              return DropdownMenuItem<WalletInstitutionOption>(
                                value: institution,
                                child: Row(
                                  children: [
                                    WalletBrandMark(
                                      logoAsset: institution.logoAsset,
                                      fallbackIcon:
                                          Icons.account_balance_rounded,
                                      width: 60,
                                      height: 30,
                                      padding: const EdgeInsets.all(4),
                                      radius: 8,
                                    ),
                                    const SizedBox(width: 10),
                                    Expanded(
                                      child: Text(
                                        institution.name,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                          color: AppColors.neutral900,
                                          fontSize: 13,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            }).toList(),
                            onChanged: (institution) {
                              setState(() {
                                if (institution != _selectedInstitution) {
                                  _accountNumberController.clear();
                                }
                                _selectedInstitution = institution;
                              });
                            },
                            validator: (institution) {
                              if (institution == null) {
                                return _selectedType == WalletType.eWallet
                                    ? 'Pilih e-wallet'
                                    : 'Pilih bank';
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: 20),
                          const _FieldLabel('Nomor Rekening'),
                          const SizedBox(height: 8),
                          TextFormField(
                            key: ValueKey(
                              '${_selectedType.name}-${_selectedInstitution?.name}',
                            ),
                            controller: _accountNumberController,
                            keyboardType: TextInputType.number,
                            textInputAction: TextInputAction.next,
                            maxLength: _accountNumberRule.maxDigits,
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly,
                              LengthLimitingTextInputFormatter(
                                _accountNumberRule.maxDigits,
                              ),
                            ],
                            decoration: _inputDecoration(
                              hintText: _selectedType == WalletType.eWallet
                                  ? 'Masukkan nomor akun e-wallet'
                                  : 'Masukkan nomor rekening',
                              icon: Icons.credit_card_rounded,
                              helperText:
                                  'Gunakan ${_accountNumberRule.description}',
                              hideCounter: true,
                            ),
                            validator: (value) {
                              final accountNumber = value?.trim() ?? '';
                              if (accountNumber.isEmpty) {
                                return _selectedType == WalletType.eWallet
                                    ? 'Nomor akun e-wallet wajib diisi'
                                    : 'Nomor rekening wajib diisi';
                              }
                              if (!_accountNumberRule.accepts(accountNumber)) {
                                return _selectedType == WalletType.eWallet
                                    ? 'Nomor e-wallet harus ${_accountNumberRule.description}'
                                    : _selectedType == WalletType.creditCard
                                        ? 'Nomor kartu harus ${_accountNumberRule.description}'
                                        : 'Nomor rekening harus ${_accountNumberRule.description}';
                              }
                              return null;
                            },
                          ),
                        ],
                        const SizedBox(height: 20),
                        _FieldLabel(
                          _isEditing ? 'Saldo Saat Ini' : 'Saldo Awal',
                        ),
                        const SizedBox(height: 8),
                        TextFormField(
                          controller: _balanceController,
                          keyboardType: TextInputType.number,
                          textInputAction: TextInputAction.next,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                          ],
                          onChanged: _formatBalance,
                          decoration: _inputDecoration(
                            hintText: '0',
                            icon: Icons.payments_rounded,
                            prefixText: 'Rp ',
                          ),
                          validator: (value) {
                            final amount = double.tryParse(
                              (value ?? '').replaceAll('.', ''),
                            );
                            if (amount == null || amount <= 0) {
                              return 'Masukkan nominal lebih dari Rp 0';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 20),
                        const _FieldLabel('Catatan Tambahan (Opsional)'),
                        const SizedBox(height: 8),
                        TextFormField(
                          controller: _noteController,
                          maxLength: 100,
                          maxLines: 3,
                          textInputAction: TextInputAction.done,
                          decoration: _inputDecoration(
                            hintText: 'Tambahkan keterangan singkat',
                            icon: Icons.notes_rounded,
                          ),
                        ),
                        const SizedBox(height: 28),
                        SafeArea(
                          top: false,
                          child: SizedBox(
                            height: 56,
                            child: ElevatedButton.icon(
                              onPressed: _submit,
                              icon: Icon(
                                _isEditing
                                    ? Icons.save_rounded
                                    : Icons.add_rounded,
                              ),
                              label: Text(widget.submitLabel),
                              style: ElevatedButton.styleFrom(
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  WalletInstitutionOption? _findInitialInstitution(WalletData? wallet) {
    if (wallet == null || wallet.type == WalletType.cash) return null;

    for (final institution in walletInstitutionsFor(wallet.type)) {
      if (institution.logoAsset == wallet.logoAsset ||
          institution.name.toLowerCase() == wallet.institution.toLowerCase()) {
        return institution;
      }
    }
    return null;
  }

  void _handleTypeChanged(WalletType type) {
    if (type == _selectedType) return;

    final availableInstitutions = walletInstitutionsFor(type);
    setState(() {
      _selectedType = type;
      _accountNumberController.clear();
      if (!availableInstitutions.contains(_selectedInstitution)) {
        _selectedInstitution = null;
      }
    });
  }

  void _formatBalance(String value) {
    final digits = value.replaceAll('.', '');
    if (digits.isEmpty) return;

    final amount = double.tryParse(digits);
    if (amount == null) return;
    final formatted = CurrencyFormatter.rupiah(amount).replaceFirst('Rp ', '');
    if (formatted == value) return;

    _balanceController.value = TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: formatted.length),
    );
  }
}

class _FieldLabel extends StatelessWidget {
  const _FieldLabel(this.label);

  final String label;

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: const TextStyle(
        color: AppColors.neutral900,
        fontSize: 14,
        fontWeight: FontWeight.w700,
      ),
    );
  }
}

class _WalletTypeGrid extends StatelessWidget {
  const _WalletTypeGrid({
    required this.selectedType,
    required this.onChanged,
  });

  final WalletType selectedType;
  final ValueChanged<WalletType> onChanged;

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: 10,
      crossAxisSpacing: 10,
      childAspectRatio: 2.35,
      children: WalletType.values.map((type) {
        final isSelected = type == selectedType;
        final color = _colorForType(type);

        return InkWell(
          onTap: () => onChanged(type),
          borderRadius: BorderRadius.circular(16),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: isSelected
                  ? color.withValues(alpha: 0.1)
                  : AppColors.neutral50,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: isSelected ? color : AppColors.neutral200,
                width: isSelected ? 2 : 1,
              ),
            ),
            child: Row(
              children: [
                Icon(
                  _iconForType(type),
                  color: isSelected ? color : AppColors.neutral500,
                  size: 21,
                ),
                const SizedBox(width: 9),
                Expanded(
                  child: Text(
                    type.shortLabel,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: isSelected ? color : AppColors.neutral700,
                      fontSize: 12,
                      fontWeight:
                          isSelected ? FontWeight.w700 : FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }
}

InputDecoration _inputDecoration({
  required String hintText,
  required IconData icon,
  String? prefixText,
  String? helperText,
  bool hideCounter = false,
}) {
  final border = OutlineInputBorder(
    borderRadius: BorderRadius.circular(16),
    borderSide: const BorderSide(color: AppColors.neutral200),
  );

  return InputDecoration(
    hintText: hintText,
    prefixText: prefixText,
    helperText: helperText,
    helperStyle: const TextStyle(
      color: AppColors.neutral500,
      fontSize: 11,
    ),
    prefixIcon: Icon(icon, color: AppColors.neutral500, size: 21),
    counterText: hideCounter ? '' : null,
    filled: true,
    fillColor: AppColors.neutral50,
    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
    border: border,
    enabledBorder: border,
    focusedBorder: border.copyWith(
      borderSide: const BorderSide(color: AppColors.primary, width: 2),
    ),
    errorBorder: border.copyWith(
      borderSide: const BorderSide(color: AppColors.error),
    ),
    focusedErrorBorder: border.copyWith(
      borderSide: const BorderSide(color: AppColors.error, width: 2),
    ),
  );
}

Color _colorForType(WalletType type) {
  switch (type) {
    case WalletType.cash:
      return AppColors.primary;
    case WalletType.bank:
      return AppColors.info;
    case WalletType.eWallet:
      return AppColors.teal;
    case WalletType.creditCard:
      return AppColors.purple;
  }
}

IconData _iconForType(WalletType type) {
  switch (type) {
    case WalletType.cash:
      return Icons.account_balance_wallet_rounded;
    case WalletType.bank:
      return Icons.account_balance_rounded;
    case WalletType.eWallet:
      return Icons.phone_android_rounded;
    case WalletType.creditCard:
      return Icons.credit_card_rounded;
  }
}
