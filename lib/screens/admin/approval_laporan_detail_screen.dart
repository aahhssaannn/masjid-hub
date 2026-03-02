import 'package:flutter/material.dart';
import 'package:masjid_hub/core/theme/app_theme.dart';
import 'package:masjid_hub/core/constants/app_spacing.dart';
import 'package:masjid_hub/main.dart';

class ApprovalLaporanDetailScreen extends StatefulWidget {
  const ApprovalLaporanDetailScreen({super.key});

  @override
  State<ApprovalLaporanDetailScreen> createState() => _ApprovalLaporanDetailScreenState();
}

class _ApprovalLaporanDetailScreenState extends State<ApprovalLaporanDetailScreen> {
  final _reasonController = TextEditingController();

  @override
  void dispose() {
    _reasonController.dispose();
    super.dispose();
  }

  void _handleApprove() {
    // Logic for approval
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Laporan Berhasil Disetujui'), backgroundColor: AppColors.success),
    );
    Navigator.pop(context);
  }

  void _handleReject() {
    if (_reasonController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Alasan penolakan wajib diisi'), backgroundColor: AppColors.error),
      );
      return;
    }
    // Logic for rejection
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Laporan Berhasil Ditolak'), backgroundColor: AppColors.error),
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Detail Laporan Keuangan'),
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
            // Status Badge
            _buildInfoCard('Status', 'Menunggu Persetujuan', Icons.info_rounded, Colors.orange),
            const SizedBox(height: AppSpacing.lg),

            // Main Details Card
            Container(
              padding: const EdgeInsets.all(AppSpacing.lg),
              decoration: BoxDecoration(
                color: AppColors.card,
                borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                border: Border.all(color: AppColors.cardBorder),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildDetailRow('Nama Masjid', 'Masjid Raya Al-Ihsan'),
                  const Divider(color: AppColors.divider, height: 32),
                  _buildDetailRow('Nama Program', 'Pembangunan Madrasah'),
                  const Divider(color: AppColors.divider, height: 32),
                  _buildDetailRow('Nominal Dana', 'Rp 25.000.000', isPrimary: true),
                  const Divider(color: AppColors.divider, height: 32),
                  _buildDetailRow('Tanggal', '28 Februari 2026'),
                  const Divider(color: AppColors.divider, height: 32),
                  const Text('Deskripsi', style: AppTextStyles.subtitle),
                  const SizedBox(height: 8),
                  const Text(
                    'Laporan penggunaan dana tahap pertama untuk pembelian material bangunan dan upah tukang selama periode 1-15 Februari 2026.',
                    style: AppTextStyles.body,
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.xl),

            // Bukti Upload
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

            // Rejection Field
            const Text('Catatan / Alasan Penolakan', style: AppTextStyles.headline3),
            const SizedBox(height: AppSpacing.lg),
            TextField(
              controller: _reasonController,
              maxLines: 3,
              decoration: InputDecoration(
                hintText: 'Masukkan alasan jika menolak laporan...',
                hintStyle: AppTextStyles.bodySmall,
                filled: true,
                fillColor: AppColors.inputBackground,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                  borderSide: BorderSide.none,
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                  borderSide: const BorderSide(color: AppColors.inputBorder),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                  borderSide: const BorderSide(color: AppColors.primary),
                ),
              ),
              style: AppTextStyles.body,
            ),
            const SizedBox(height: AppSpacing.xxxl),

            // Action Buttons
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: _handleReject,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.transparent,
                      foregroundColor: AppColors.error,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                        side: const BorderSide(color: AppColors.error),
                      ),
                      elevation: 0,
                    ),
                    child: const Text('Tolak Laporan', style: TextStyle(fontWeight: FontWeight.w700)),
                  ),
                ),
                const SizedBox(width: AppSpacing.lg),
                Expanded(
                  child: ElevatedButton(
                    onPressed: _handleApprove,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: Colors.black, // Background Hijau + Text Hitam
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                      ),
                      elevation: 0,
                    ),
                    child: const Text('Setujui Laporan', style: TextStyle(fontWeight: FontWeight.w700)),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.xxxl),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCard(String label, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Row(
        children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(width: AppSpacing.md),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: const TextStyle(color: AppColors.textMuted, fontSize: 10, fontWeight: FontWeight.w600)),
              Text(value, style: TextStyle(color: color, fontWeight: FontWeight.w700, fontSize: 14)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, String value, {bool isPrimary = false}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: AppTextStyles.subtitle),
        const SizedBox(height: 4),
        Text(
          value,
          style: isPrimary 
            ? AppTextStyles.headline3.copyWith(color: AppColors.primary)
            : AppTextStyles.title,
        ),
      ],
    );
  }
}
