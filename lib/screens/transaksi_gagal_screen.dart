import 'package:flutter/material.dart';
import 'package:masjid_hub/core/theme/app_theme.dart';
import 'package:masjid_hub/core/constants/app_spacing.dart';
import 'package:masjid_hub/main.dart';
import 'package:masjid_hub/models/donation_program.dart';

class TransaksiGagalScreen extends StatelessWidget {
  const TransaksiGagalScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final program = ModalRoute.of(context)!.settings.arguments as DonationProgram;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xxl),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(),
              _buildErrorIcon(),
              const SizedBox(height: AppSpacing.xxxl),
              const Text('Transaksi Gagal', style: AppTextStyles.headline2),
              const SizedBox(height: AppSpacing.md),
              const Text(
                'Mohon maaf, terjadi kendala teknis saat memproses transaksi Anda. Silakan coba beberapa saat lagi.',
                style: AppTextStyles.subtitle,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 48),
              _buildErrorDetails(),
              const Spacer(),
              _buildActionButtons(context, program),
              const SizedBox(height: AppSpacing.xxxl),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildErrorIcon() {
    return Container(
      width: 100,
      height: 100,
      decoration: BoxDecoration(
        color: AppColors.error.withValues(alpha: 0.1),
        shape: BoxShape.circle,
      ),
      child: Center(
        child: Container(
          width: 70,
          height: 70,
          decoration: const BoxDecoration(
            color: AppColors.error,
            shape: BoxShape.circle,
          ),
          child: const Icon(Icons.close_rounded, color: Colors.white, size: 40),
        ),
      ),
    );
  }

  Widget _buildErrorDetails() {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.xl),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Column(
        children: [
          Row(
            children: [
              const Icon(Icons.info_outline_rounded, color: AppColors.textMuted, size: 20),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Text(
                  'Koneksi bank terputus atau saldo tidak mencukupi.',
                  style: AppTextStyles.bodySmall.copyWith(color: AppColors.textSecondary),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildActionButtons(BuildContext context, DonationProgram program) {
    return Column(
      children: [
        ElevatedButton(
          onPressed: () => Navigator.pushReplacementNamed(
            context,
            AppRoutes.konfirmasiDonasi,
            arguments: program,
          ),
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primary,
            foregroundColor: AppColors.textOnPrimary,
            minimumSize: const Size(double.infinity, 56),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
            ),
            elevation: 0,
          ),
          child: const Text('Coba Lagi', style: AppTextStyles.button),
        ),
        const SizedBox(height: AppSpacing.md),
        TextButton(
          onPressed: () => Navigator.pushNamedAndRemoveUntil(
            context,
            AppRoutes.main,
            (route) => false,
          ),
          child: const Text(
            'Kembali ke Beranda',
            style: TextStyle(
              color: AppColors.textSecondary,
              fontFamily: AppTextStyles.fontFamily,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}
