import 'package:flutter/material.dart';
import 'package:masjid_hub/core/theme/app_theme.dart';
import 'package:masjid_hub/core/constants/app_spacing.dart';
import 'package:masjid_hub/main.dart';

class TakmirLaporanListScreen extends StatelessWidget {
  const TakmirLaporanListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Laporan Keuangan'),
        automaticallyImplyLeading: false, // In bottom nav
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(AppSpacing.xxl),
        itemCount: 4,
        itemBuilder: (context, index) {
          final status = index == 0 ? 'DITOLAK' : (index == 1 ? 'MENUNGGU' : 'DISETUJUI');
          final color = index == 0 ? Colors.red : (index == 1 ? Colors.orange : AppColors.primary);

          return GestureDetector(
            onTap: () => Navigator.pushNamed(context, AppRoutes.takmirLaporanDetail),
            child: Container(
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
                      _buildBadge(status, color),
                      Text('Februari 2026', style: AppTextStyles.caption),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text('Realisasi Dana Operasional Masjid', style: AppTextStyles.title),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Rp 5.400.000', style: AppTextStyles.bodySmall.copyWith(color: AppColors.primary)),
                      const Icon(Icons.chevron_right_rounded, color: AppColors.textMuted),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.pushNamed(context, AppRoutes.takmirTambahLaporan),
        backgroundColor: AppColors.primary,
        child: const Icon(Icons.add_rounded, color: Colors.black),
      ),
    );
  }

  Widget _buildBadge(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Text(
        text, 
        style: TextStyle(color: color, fontSize: 9, fontWeight: FontWeight.w700),
      ),
    );
  }
}
