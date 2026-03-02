import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:masjid_hub/core/theme/app_theme.dart';
import 'package:masjid_hub/core/constants/app_spacing.dart';
import 'package:masjid_hub/main.dart';
import 'package:masjid_hub/models/donation_program.dart';
import 'dart:math';

class KonfirmasiDonasiScreen extends StatefulWidget {
  const KonfirmasiDonasiScreen({super.key});

  @override
  State<KonfirmasiDonasiScreen> createState() => _KonfirmasiDonasiScreenState();
}

class _KonfirmasiDonasiScreenState extends State<KonfirmasiDonasiScreen> {
  final _amountController = TextEditingController();
  final List<int> _quickAmounts = [10000, 25000, 50000, 100000, 250000, 500000];
  String? _errorText;
  bool _isLoading = false;

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  void _selectQuickAmount(int amount) {
    setState(() {
      _amountController.text = amount.toString();
      _errorText = null;
    });
  }

  void _handleConfirm() async {
    final amountStr = _amountController.text.trim();
    if (amountStr.isEmpty) {
      setState(() => _errorText = 'Nominal tidak boleh kosong');
      return;
    }

    final amount = int.tryParse(amountStr);
    if (amount == null || amount <= 0) {
      setState(() => _errorText = 'Nominal harus lebih dari 0');
      return;
    }

    if (amount < 1000) {
      setState(() => _errorText = 'Minimal donasi Rp 1.000');
      return;
    }

    setState(() {
      _isLoading = true;
      _errorText = null;
    });

    // Simulate payment processing
    await Future.delayed(const Duration(seconds: 2));

    if (!mounted) return;

    // Randomize success/failure
    final isSuccess = Random().nextBool();
    
    final program = ModalRoute.of(context)!.settings.arguments as DonationProgram;

    if (isSuccess) {
      Navigator.pushReplacementNamed(
        context,
        AppRoutes.transaksiBerhasil,
        arguments: {
          'program': program,
          'amount': amount,
        },
      );
    } else {
      Navigator.pushReplacementNamed(
        context,
        AppRoutes.transaksiGagal,
        arguments: program,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final program = ModalRoute.of(context)!.settings.arguments as DonationProgram;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Konfirmasi Donasi'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.xxl),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildProgramSummary(program),
            const SizedBox(height: AppSpacing.xxxl),
            const Text('Masukkan Nominal Donasi', style: AppTextStyles.title),
            const SizedBox(height: AppSpacing.lg),
            _buildAmountInput(),
            const SizedBox(height: AppSpacing.xl),
            _buildQuickSelect(),
            const SizedBox(height: AppSpacing.xxxl),
            const Text('Metode Pembayaran', style: AppTextStyles.title),
            const SizedBox(height: AppSpacing.lg),
            _buildPaymentSelector(),
            const SizedBox(height: 40),
            _buildConfirmButton(),
          ],
        ),
      ),
    );
  }

  Widget _buildProgramSummary(DonationProgram program) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.asset(
              program.imageUrl,
              width: 60,
              height: 60,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  program.title,
                  style: AppTextStyles.body.copyWith(fontWeight: FontWeight.w700),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(program.masjid, style: AppTextStyles.caption),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAmountInput() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          decoration: BoxDecoration(
            color: AppColors.inputBackground,
            borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
            border: Border.all(
              color: _errorText != null ? AppColors.error : AppColors.inputBorder,
              width: _errorText != null ? 2 : 1,
            ),
          ),
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl, vertical: AppSpacing.sm),
          child: Row(
            children: [
              const Text(
                'Rp',
                style: TextStyle(
                  fontFamily: AppTextStyles.fontFamily,
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: TextField(
                  controller: _amountController,
                  keyboardType: TextInputType.number,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  style: const TextStyle(
                    fontFamily: AppTextStyles.fontFamily,
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                  decoration: const InputDecoration(
                    hintText: '0',
                    hintStyle: TextStyle(color: AppColors.textMuted),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.zero,
                  ),
                  onChanged: (_) => setState(() => _errorText = null),
                ),
              ),
            ],
          ),
        ),
        if (_errorText != null)
          Padding(
            padding: const EdgeInsets.only(top: 8, left: 4),
            child: Text(
              _errorText!,
              style: AppTextStyles.caption.copyWith(color: AppColors.error),
            ),
          ),
      ],
    );
  }

  Widget _buildQuickSelect() {
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: _quickAmounts.map((amount) {
        final isSelected = _amountController.text == amount.toString();
        return GestureDetector(
          onTap: () => _selectQuickAmount(amount),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: BoxDecoration(
              color: isSelected ? AppColors.primary.withValues(alpha: 0.1) : AppColors.surfaceVariant,
              borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
              border: Border.all(
                color: isSelected ? AppColors.primary : AppColors.cardBorder,
              ),
            ),
            child: Text(
              _formatQuickAmount(amount),
              style: TextStyle(
                fontFamily: AppTextStyles.fontFamily,
                fontSize: 13,
                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                color: isSelected ? AppColors.primary : AppColors.textSecondary,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildPaymentSelector() {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: const Color(0xFF0D2B1A),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(Icons.account_balance_wallet_rounded, color: AppColors.primary, size: 20),
          ),
          const SizedBox(width: AppSpacing.md),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Saldo MasjidHub', style: AppTextStyles.body),
                Text('Saldo: Rp 1.250.000', style: AppTextStyles.caption),
              ],
            ),
          ),
          const Icon(Icons.keyboard_arrow_down_rounded, color: AppColors.textMuted),
        ],
      ),
    );
  }

  Widget _buildConfirmButton() {
    return ElevatedButton(
      onPressed: _isLoading ? null : _handleConfirm,
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.textOnPrimary,
        minimumSize: const Size(double.infinity, 56),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
        ),
        elevation: 0,
      ),
      child: _isLoading
          ? const SizedBox(
              height: 24,
              width: 24,
              child: CircularProgressIndicator(
                color: AppColors.textOnPrimary,
                strokeWidth: 3,
              ),
            )
          : const Text('Konfirmasi Donasi', style: AppTextStyles.button),
    );
  }

  String _formatQuickAmount(int amount) {
    if (amount >= 1000) {
      return '${(amount / 1000).toInt()}k';
    }
    return amount.toString();
  }
}
