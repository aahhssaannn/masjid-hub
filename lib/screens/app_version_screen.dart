import 'package:flutter/material.dart';
import 'package:masjid_hub/core/theme/app_theme.dart';
import 'package:masjid_hub/core/constants/app_spacing.dart';

class AppVersionScreen extends StatelessWidget {
  const AppVersionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, color: AppColors.textPrimary, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Versi Aplikasi', style: AppTextStyles.headline3),
      ),
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: const Center(
                  child: Icon(Icons.mosque_rounded, color: AppColors.primary, size: 56),
                ),
              ),
              const SizedBox(height: AppSpacing.xxl),
              const Text('MasjidHub', style: AppTextStyles.headline2),
              const SizedBox(height: AppSpacing.xs),
              const Text('Version 1.0.0 (Build 20240524)', style: AppTextStyles.subtitle),
              const SizedBox(height: AppSpacing.xxxl),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: AppSpacing.xxxl),
                child: Text(
                  'Terima kasih telah menggunakan MasjidHub. Kami terus berupaya memberikan pengalaman terbaik untuk mengelola masjid dan donasi Anda.',
                  style: AppTextStyles.bodySmall,
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: AppSpacing.xxxl),
              const Text('© 2024 MasjidHub Team', style: TextStyle(fontFamily: 'Manrope', fontSize: 12, color: AppColors.textMuted)),
            ],
          ),
        ),
      ),
    );
  }
}
