import 'package:flutter/material.dart';
import 'package:masjid_hub/core/theme/app_theme.dart';
import 'package:masjid_hub/core/constants/app_spacing.dart';
import 'package:masjid_hub/main.dart';
import 'package:masjid_hub/widgets/app_button.dart';

import 'package:supabase_flutter/supabase_flutter.dart';

class WaitingVerificationScreen extends StatefulWidget {
  const WaitingVerificationScreen({super.key});

  @override
  State<WaitingVerificationScreen> createState() => _WaitingVerificationScreenState();
}

class _WaitingVerificationScreenState extends State<WaitingVerificationScreen> {
  bool _isChecking = false;

  Future<void> _checkStatus() async {
    setState(() => _isChecking = true);
    try {
      final user = Supabase.instance.client.auth.currentUser;
      if (user != null) {
        final profile = await Supabase.instance.client
            .from('profiles')
            .select('is_verified')
            .eq('id', user.id)
            .single();

        final isVerified = profile['is_verified'] as bool? ?? false;
        
        if (mounted) {
          if (isVerified) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Akun Anda telah diverifikasi!')),
            );
            Navigator.pushReplacementNamed(context, AppRoutes.main);
          } else {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Akun Anda masih dalam proses peninjauan.')),
            );
          }
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Gagal memeriksa status'), backgroundColor: AppColors.error),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isChecking = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xxl),
          child: Column(
            children: [
              const SizedBox(height: AppSpacing.lg),
              Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: const Icon(Icons.arrow_back_ios_new_rounded, color: AppColors.textPrimary, size: 20),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  const Text('Verifikasi Akun', style: AppTextStyles.headline3),
                ],
              ),
              const Spacer(),
              Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: const Center(
                  child: Icon(Icons.hourglass_top_rounded, color: AppColors.primary, size: 56),
                ),
              ),
              const SizedBox(height: AppSpacing.xxxl),
              const Text('Menunggu Verifikasi', style: AppTextStyles.headline2),
              const SizedBox(height: AppSpacing.md),
              const Text(
                'Akun Takmir Anda sedang dalam proses peninjauan oleh Super Admin. Anda akan mendapatkan akses penuh setelah disetujui.',
                style: AppTextStyles.subtitle,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppSpacing.xxxl),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                decoration: BoxDecoration(
                  color: const Color(0xFF211A0D),
                  borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                  border: Border.all(color: AppColors.warning.withValues(alpha: 0.3)),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(width: 8, height: 8, decoration: const BoxDecoration(color: AppColors.warning, shape: BoxShape.circle)),
                    const SizedBox(width: 10),
                    const Text('Sedang Ditinjau', style: TextStyle(fontFamily: 'Manrope', fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.warning)),
                  ],
                ),
              ),
              const Spacer(),
              AppButton(
                label: _isChecking ? 'Memeriksa...' : 'Cek Status Sekarang',
                onTap: _isChecking ? null : _checkStatus,
              ),
              const SizedBox(height: AppSpacing.md),
              TextButton(
                onPressed: () => Navigator.pushReplacementNamed(context, AppRoutes.login),
                child: const Text(
                  'Kembali ke Masuk',
                  style: TextStyle(color: AppColors.textMuted, fontFamily: 'Manrope', fontWeight: FontWeight.w600),
                ),
              ),
              const SizedBox(height: AppSpacing.xxxl),
            ],
          ),
        ),
      ),
    );
  }
}
