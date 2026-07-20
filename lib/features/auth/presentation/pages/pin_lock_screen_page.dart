import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../shared/presentation/widgets/app_back_button.dart';

class PinLockScreenPage extends StatefulWidget {
  const PinLockScreenPage({super.key});

  @override
  State<PinLockScreenPage> createState() => _PinLockScreenPageState();
}

class _PinLockScreenPageState extends State<PinLockScreenPage> {
  String _enteredPin = '';
  final int _pinLength = 6;

  void _onNumberPressed(String number) {
    if (_enteredPin.length < _pinLength) {
      setState(() => _enteredPin += number);
      if (_enteredPin.length == _pinLength) {
        Future.delayed(const Duration(milliseconds: 300), () {
          if (!mounted) {
            return;
          }
          context.go('/main');
        });
      }
    }
  }

  void _onBackspacePressed() {
    if (_enteredPin.isNotEmpty) {
      setState(
          () => _enteredPin = _enteredPin.substring(0, _enteredPin.length - 1));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: AppColors.transparent,
      appBar: AppBar(
          backgroundColor: AppColors.transparent,
          surfaceTintColor: AppColors.transparent,
          shadowColor: AppColors.transparent,
          elevation: 0,
          systemOverlayStyle: SystemUiOverlayStyle.dark,
          leading: const AppBackButton()),
      body: Stack(
        children: [
          Image.asset(
            'assets/images/backgrounds/bg_auth.png',
            fit: BoxFit.cover,
            width: double.infinity,
            height: double.infinity,
            errorBuilder: (context, error, stackTrace) =>
                Container(color: AppColors.background),
          ),
          SafeArea(
            child: Column(
              children: [
                const Spacer(flex: 1),
                const Text("Buat PIN Keamanan",
                    style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: AppColors.neutral900)),
                const SizedBox(height: 8),
                const Text("PIN digunakan untuk melindungi transaksi Anda",
                    style: TextStyle(color: AppColors.textSecondary)),
                const SizedBox(height: 32),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(_pinLength, (index) {
                    return Container(
                      margin: const EdgeInsets.symmetric(horizontal: 8),
                      width: 20,
                      height: 20,
                      decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: index < _enteredPin.length
                              ? AppColors.primary
                              : AppColors.neutral200),
                    );
                  }),
                ),
                const Spacer(flex: 2),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 32.0),
                  child: GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 3,
                            childAspectRatio: 1.2,
                            mainAxisSpacing: 16),
                    itemCount: 12,
                    itemBuilder: (context, index) {
                      if (index == 9) {
                        return const SizedBox.shrink();
                      }
                      if (index == 10) {
                        return _buildNumpadButton(
                            "0", () => _onNumberPressed("0"));
                      }
                      if (index == 11) {
                        return IconButton(
                            onPressed: _onBackspacePressed,
                            icon: const Icon(Icons.backspace_outlined,
                                size: 26, color: AppColors.neutral800));
                      }

                      final number = (index + 1).toString();
                      return _buildNumpadButton(
                          number, () => _onNumberPressed(number));
                    },
                  ),
                ),
                const SizedBox(height: 32),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNumpadButton(String number, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(40),
      child: Center(
          child: Text(number,
              style: const TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.w600,
                  color: AppColors.neutral900))),
    );
  }
}
