import 'package:flutter/material.dart';
import 'package:masjid_hub/core/theme/app_theme.dart';
import 'package:masjid_hub/core/constants/app_spacing.dart';
import 'package:masjid_hub/main.dart';

class ApprovalLaporanScreen extends StatelessWidget {
  const ApprovalLaporanScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Approval Laporan Keuangan'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(AppSpacing.xxl),
        itemCount: 5, // Dummy count
        itemBuilder: (context, index) {
          return Container(
            margin: const EdgeInsets.only(bottom: AppSpacing.md),
            padding: const EdgeInsets.all(AppSpacing.lg),
            decoration: BoxDecoration(
              color: AppColors.card,
              borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
              border: Border.all(color: AppColors.cardBorder),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Masjid Al-Barkah', style: AppTextStyles.subtitle.copyWith(color: AppColors.primary)),
                    Text('28 Feb 2026', style: AppTextStyles.caption),
                  ],
                ),
                const SizedBox(height: 8),
                Text('Laporan Renovasi MCK Tahap 2', style: AppTextStyles.title),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Rp 12.500.000', style: AppTextStyles.headline3.copyWith(fontSize: 16)),
                    ElevatedButton(
                      onPressed: () => Navigator.pushNamed(context, AppRoutes.adminApprovalLaporanDetail),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: Colors.black, // Background Hijau + Text Hitam
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        minimumSize: Size.zero,
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                        ),
                      ),
                      child: const Text('Detail', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
