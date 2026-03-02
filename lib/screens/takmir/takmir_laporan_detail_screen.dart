import 'package:flutter/material.dart';
import 'package:masjid_hub/core/theme/app_theme.dart';
import 'package:masjid_hub/core/constants/app_spacing.dart';
import 'package:masjid_hub/main.dart';

class TakmirLaporanDetailScreen extends StatelessWidget {
  const TakmirLaporanDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Detail Laporan'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.xxl),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Status & Catatan Revisi (Jika Ditolak)
            _buildStatusSection('DITOLAK', 'Laporan tidak sesuai dengan bukti transfer tahap 2.', Colors.red),
            const SizedBox(height: AppSpacing.xl),

            // Summary Info
            const Text('Informasi Umum', style: AppTextStyles.headline3),
            const SizedBox(height: AppSpacing.lg),
            Container(
              padding: const EdgeInsets.all(AppSpacing.lg),
              decoration: BoxDecoration(
                color: AppColors.card,
                borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                border: Border.all(color: AppColors.cardBorder),
              ),
              child: Column(
                children: [
                  _buildInfoRow('Jenis Laporan', 'Penggunaan Dana'),
                  const Divider(color: AppColors.divider, height: 24),
                  _buildInfoRow('Nama Program', 'Renovasi Atap'),
                  const Divider(color: AppColors.divider, height: 24),
                  _buildInfoRow('Tanggal Kirim', '28 Feb 2026'),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.xxxl),

            // Transaksi Section
            const Text('Detail Transaksi', style: AppTextStyles.headline3),
            const SizedBox(height: AppSpacing.lg),
            _buildTransactionCard('Pemasukan', 'Rp 15.000.000', Icons.arrow_downward_rounded, AppColors.income),
            const SizedBox(height: AppSpacing.md),
            _buildTransactionCard('Pengeluaran', 'Rp 12.400.000', Icons.arrow_upward_rounded, AppColors.expense),
            const SizedBox(height: AppSpacing.xxxl),

            // Evidence
            const Text('Bukti Transaksi', style: AppTextStyles.headline3),
            const SizedBox(height: AppSpacing.lg),
            Container(
              height: 200,
              width: double.infinity,
              decoration: BoxDecoration(
                color: AppColors.surfaceVariant,
                borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                border: Border.all(color: AppColors.cardBorder),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                child: Image.asset(
                  'assets/images/dummy.jpg',
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => const Center(
                    child: Icon(Icons.image_rounded, color: AppColors.textMuted, size: 48),
                  ),
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.xxxl),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusSection(String status, String note, Color color) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.info_rounded, color: color, size: 20),
              const SizedBox(width: 8),
              Text('STATUS: $status', style: TextStyle(color: color, fontWeight: FontWeight.w800, fontSize: 12)),
            ],
          ),
          const SizedBox(height: 12),
          const Text('Catatan Revisi:', style: TextStyle(color: AppColors.textPrimary, fontWeight: FontWeight.bold, fontSize: 13)),
          const SizedBox(height: 4),
          Text(note, style: AppTextStyles.bodySmall.copyWith(color: AppColors.textSecondary)),
        ],
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: AppTextStyles.subtitle),
        Text(value, style: AppTextStyles.title.copyWith(fontSize: 14)),
      ],
    );
  }

  Widget _buildTransactionCard(String label, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(width: AppSpacing.lg),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: AppTextStyles.subtitle),
                Text(value, style: AppTextStyles.headline3.copyWith(color: color, fontSize: 18)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
