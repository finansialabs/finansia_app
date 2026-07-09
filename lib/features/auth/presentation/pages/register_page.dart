import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _isObscure = true;

  double _strengthValue = 0.0;
  String _strengthLabel = '';
  Color _strengthColor = Colors.transparent;

  bool _hasMinLength = false;
  bool _hasUpperLower = false;
  bool _hasNumber = false;
  bool _hasSymbol = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _evaluatePasswordStrength(String password) {
    setState(() {
      _hasMinLength = password.length >= 8;
      _hasUpperLower = password.contains(RegExp(r'[A-Z]')) &&
          password.contains(RegExp(r'[a-z]'));
      _hasNumber = password.contains(RegExp(r'[0-9]'));
      _hasSymbol = password.contains(RegExp(r'[!@#\$%^&*(),.?":{}|<>]'));

      int metCount = (_hasMinLength ? 1 : 0) +
          (_hasUpperLower ? 1 : 0) +
          (_hasNumber ? 1 : 0) +
          (_hasSymbol ? 1 : 0);

      if (password.isEmpty) {
        _strengthValue = 0.0;
        _strengthLabel = '';
        _strengthColor = Colors.transparent;
      } else if (metCount <= 1) {
        _strengthValue = 0.25;
        _strengthLabel = 'Lemah';
        _strengthColor = AppColors.error;
      } else if (metCount == 2) {
        _strengthValue = 0.50;
        _strengthLabel = 'Sedang';
        _strengthColor = AppColors.warning;
      } else if (metCount == 3) {
        _strengthValue = 0.75;
        _strengthLabel = 'Kuat';
        _strengthColor = AppColors.primaryLight;
      } else {
        _strengthValue = 1.0;
        _strengthLabel = 'Sangat Kuat';
        _strengthColor = AppColors.success;
      }
    });
  }

  Widget _buildRequirementItem(String text, bool isMet) {
    return Row(
      children: [
        Icon(isMet ? Icons.check_circle : Icons.radio_button_unchecked,
            color: isMet ? Colors.green : AppColors.neutral400, size: 18),
        const SizedBox(width: 8),
        Text(text,
            style: TextStyle(
                fontSize: 13,
                color: isMet ? AppColors.neutral900 : AppColors.neutral500,
                fontWeight: isMet ? FontWeight.w600 : FontWeight.w400)),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        systemOverlayStyle: SystemUiOverlayStyle.dark,
        leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios_new,
                color: AppColors.neutral900),
            onPressed: () => context.pop()),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Buat Akun Baru",
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: AppColors.neutral900)),
              const SizedBox(height: 8),
              Text("Mulai perjalanan finansial Anda bersama kami",
                  style: Theme.of(context)
                      .textTheme
                      .bodyLarge
                      ?.copyWith(color: AppColors.textSecondary)),
              const SizedBox(height: 40),
              TextFormField(
                controller: _nameController,
                decoration: InputDecoration(
                    hintText: "Nama Lengkap",
                    prefixIcon: const Icon(Icons.person_outline_rounded,
                        color: AppColors.neutral500),
                    filled: true,
                    fillColor: AppColors.neutral100,
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide.none)),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                    hintText: "Alamat Email",
                    prefixIcon: const Icon(Icons.email_outlined,
                        color: AppColors.neutral500),
                    filled: true,
                    fillColor: AppColors.neutral100,
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide.none)),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _passwordController,
                obscureText: _isObscure,
                onChanged: _evaluatePasswordStrength,
                decoration: InputDecoration(
                  hintText: "Kata Sandi",
                  prefixIcon: const Icon(Icons.lock_outline_rounded,
                      color: AppColors.neutral500),
                  suffixIcon: IconButton(
                      icon: Icon(
                          _isObscure
                              ? Icons.visibility_off_outlined
                              : Icons.visibility_outlined,
                          color: AppColors.neutral500),
                      onPressed: () =>
                          setState(() => _isObscure = !_isObscure)),
                  filled: true,
                  fillColor: AppColors.neutral100,
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide.none),
                ),
              ),
              if (_passwordController.text.isNotEmpty) ...[
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                        child: ClipRRect(
                            borderRadius: BorderRadius.circular(4),
                            child: LinearProgressIndicator(
                                value: _strengthValue,
                                backgroundColor: AppColors.neutral200,
                                color: _strengthColor,
                                minHeight: 6))),
                    const SizedBox(width: 12),
                    Text(_strengthLabel,
                        style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: _strengthColor)),
                  ],
                ),
                const SizedBox(height: 16),
                Column(
                  children: [
                    _buildRequirementItem("Minimal 8 karakter", _hasMinLength),
                    const SizedBox(height: 8),
                    _buildRequirementItem(
                        "Huruf besar & kecil (A-Z, a-z)", _hasUpperLower),
                    const SizedBox(height: 8),
                    _buildRequirementItem("Mengandung angka (0-9)", _hasNumber),
                    const SizedBox(height: 8),
                    _buildRequirementItem(
                        "Mengandung simbol (!@#\$...)", _hasSymbol),
                  ],
                ),
              ],
              const SizedBox(height: 40),
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: () =>
                      context.push('/pin'), // Mengarah ke setup PIN
                  style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16))),
                  child: const Text("Daftar Sekarang",
                      style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white)),
                ),
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}
